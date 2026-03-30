## Encounter state machine. Handles the turn loop for both encounter types,
## the Gun bypass path, and end-of-encounter tithe settlement.
## Lives as a node in the encounter scene.
##
## Turn flow (hand persists across turns):
##   SETUP → ROLL → DRAW → PLAY → RESOLVE → (next turn: ROLL → ...)
##                                         → (encounter won/lost: SETTLE → END)
##   SETUP → BYPASSED → END  (The Gun)
##
## SETTLE phase: tithes remaining in hand are settled at penalty rate.
## Hand is discarded after settlement.
##
## Two encounter types with different resolution rules:
##   ONE_ON_ONE — persistent skepticism pool across turns.
##   CROWD — per-turn difficulty, self-contained moments.
class_name EncounterState extends Node

enum Phase {
	SETUP,     ## Pre-encounter — choose divination set, view NPC
	ROLL,      ## Rolling the divination set
	DRAW,      ## Drawing cards based on roll result
	PLAY,      ## Player selects and plays cards
	RESOLVE,   ## Cards resolve against skepticism
	SETTLE,    ## End-of-encounter tithe settlement
	BYPASSED,  ## The Gun was used — skip everything
	END,       ## Encounter complete (win, lose, or bypassed)
}

enum Outcome {
	NONE,
	WIN,        ## Skepticism drained to zero (one-on-one) or enough rounds won (crowd)
	LOSE,       ## Player concedes or runs out of options
	BYPASSED,   ## The Gun
}

enum EncounterType {
	ONE_ON_ONE,  ## Persistent skepticism across turns — reading cart, personal marks
	CROWD,       ## Per-turn difficulty, self-contained — street performances
}

signal phase_changed(phase: Phase)
signal turn_started(turn_number: int)
signal encounter_ended(outcome: Outcome)
## Crowd-specific: emitted after each turn resolves so UI can show per-turn results.
signal crowd_turn_resolved(persuasion: int, difficulty: int, succeeded: bool)
## Emitted during SETTLE for each tithe still in hand. Caller handles payment.
signal tithe_settlement_due(card: CardInstance, boon: BoonData, penalized_cost: int)
## Emitted when settlement is complete and encounter is ready to end.
signal settlement_complete(total_cost: int, tithes_settled: int)

@export var deck: DeckState
@export var npc: NPCData
@export var encounter_type: EncounterType = EncounterType.ONE_ON_ONE

## -- Crowd encounter config --

## How many turns the crowd performance lasts.
@export var crowd_total_rounds: int = 3

## Base difficulty per crowd turn.
@export var crowd_base_difficulty: int = 5

var current_phase: Phase = Phase.SETUP
var current_turn: int = 0
var outcome: Outcome = Outcome.NONE

## One-on-one: remaining skepticism to drain across the whole encounter.
var remaining_skepticism: int = 0

## Crowd: how many individual turns the player has won.
var crowd_rounds_won: int = 0

## Last roll result for the current turn.
var last_roll: RollResult


func start_encounter() -> void:
	current_turn = 0
	outcome = Outcome.NONE
	crowd_rounds_won = 0
	if encounter_type == EncounterType.ONE_ON_ONE:
		remaining_skepticism = npc.skepticism
	_set_phase(Phase.SETUP)


## The Gun — bypass the entire encounter. Consumes a bullet from RunData.
## The caller is responsible for checking and decrementing gun_bullets.
func use_gun() -> void:
	outcome = Outcome.BYPASSED
	_set_phase(Phase.BYPASSED)
	_set_phase(Phase.END)
	encounter_ended.emit(outcome)


## Begin a new turn: roll the divination set.
func begin_turn(divination_set: DivinationSetData) -> void:
	current_turn += 1
	turn_started.emit(current_turn)
	last_roll = divination_set.roll()
	_set_phase(Phase.ROLL)


## After roll animation, draw cards into the persistent hand.
func proceed_to_draw() -> void:
	deck.draw(last_roll.draw_count)
	_set_phase(Phase.DRAW)


## Player is now choosing cards to play.
func proceed_to_play() -> void:
	_set_phase(Phase.PLAY)


## Resolve played cards. Dispatches to the correct resolution logic.
## Hand is NOT discarded — it persists to next turn.
func resolve_played_cards(played: Array[CardInstance]) -> void:
	_set_phase(Phase.RESOLVE)
	var total_persuasion: int = 0
	for card in played:
		total_persuasion += card.get_persuasion()
		deck.play_from_hand(card)

	match encounter_type:
		EncounterType.ONE_ON_ONE:
			_resolve_one_on_one(total_persuasion)
		EncounterType.CROWD:
			_resolve_crowd(total_persuasion)


## Player concedes the encounter. Tithes in hand still settle.
func concede() -> void:
	outcome = Outcome.LOSE
	_settle_tithes()


## -- Settlement --

## Settle all tithes remaining in hand at the penalized rate.
## Emits tithe_settlement_due for each tithe so the caller can handle payment.
## Then discards the full hand and ends the encounter.
func _settle_tithes() -> void:
	_set_phase(Phase.SETTLE)
	var tithes: Array[CardInstance] = deck.get_tithes_in_hand()
	var total_cost: int = 0
	for tithe in tithes:
		var boon: BoonData = deck._find_boon_for_instance(tithe)
		var multiplier: float = boon.tithe_held_multiplier if boon else 1.5
		var penalized_cost: int = ceili(tithe.data.cost * multiplier)
		total_cost += penalized_cost
		tithe_settlement_due.emit(tithe, boon, penalized_cost)
	settlement_complete.emit(total_cost, tithes.size())
	deck.discard_hand()
	_set_phase(Phase.END)
	encounter_ended.emit(outcome)


## -- Resolution strategies --

func _resolve_one_on_one(persuasion: int) -> void:
	remaining_skepticism = maxi(0, remaining_skepticism - persuasion)
	if remaining_skepticism <= 0:
		outcome = Outcome.WIN
		_settle_tithes()


func _resolve_crowd(persuasion: int) -> void:
	var difficulty: int = crowd_base_difficulty
	var succeeded: bool = persuasion >= difficulty
	if succeeded:
		crowd_rounds_won += 1
	crowd_turn_resolved.emit(persuasion, difficulty, succeeded)

	if current_turn >= crowd_total_rounds:
		if crowd_rounds_won > crowd_total_rounds / 2:
			outcome = Outcome.WIN
		else:
			outcome = Outcome.LOSE
		_settle_tithes()


func _set_phase(phase: Phase) -> void:
	current_phase = phase
	phase_changed.emit(phase)
