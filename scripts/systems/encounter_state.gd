## Encounter state machine. Handles the turn loop for both encounter types
## and the Gun bypass path. Lives as a node in the encounter scene.
##
## Flow:
##   SETUP → ROLL → DRAW → PLAY → RESOLVE → (next turn or END)
##   SETUP → BYPASSED → END  (The Gun)
##
## Subclasses or type config handle the difference between
## one-on-one (persistent skepticism) and crowd (per-roll difficulty).
class_name EncounterState extends Node

enum Phase {
	SETUP,     ## Pre-encounter — choose divination set, view NPC
	ROLL,      ## Rolling the divination set
	DRAW,      ## Drawing cards based on roll result
	PLAY,      ## Player selects and plays cards
	RESOLVE,   ## Cards resolve against NPC skepticism
	BYPASSED,  ## The Gun was used — skip everything
	END,       ## Encounter complete (win, lose, or bypassed)
}

enum Outcome {
	NONE,
	WIN,        ## Skepticism drained to zero
	LOSE,       ## Player concedes or runs out of options
	BYPASSED,   ## The Gun
}

signal phase_changed(phase: Phase)
signal turn_started(turn_number: int)
signal encounter_ended(outcome: Outcome)

@export var deck: DeckState
@export var npc: NPCData

var current_phase: Phase = Phase.SETUP
var current_turn: int = 0
var outcome: Outcome = Outcome.NONE

## Remaining skepticism for one-on-one. Crowd encounters reset per turn.
var remaining_skepticism: int = 0

## Last roll result for the current turn.
var last_roll: RollResult


func start_encounter() -> void:
	current_turn = 0
	outcome = Outcome.NONE
	remaining_skepticism = npc.skepticism
	_set_phase(Phase.SETUP)


## The Gun — bypass the entire encounter.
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


## After roll animation, draw cards.
func proceed_to_draw() -> void:
	deck.draw(last_roll.draw_count)
	_set_phase(Phase.DRAW)


## Player is now choosing cards to play.
func proceed_to_play() -> void:
	_set_phase(Phase.PLAY)


## Resolve played cards against skepticism.
func resolve_played_cards(played: Array[CardInstance]) -> void:
	_set_phase(Phase.RESOLVE)
	var total_persuasion: int = 0
	for card in played:
		total_persuasion += card.get_persuasion()
		deck.play_from_hand(card)
	remaining_skepticism = maxi(0, remaining_skepticism - total_persuasion)

	if remaining_skepticism <= 0:
		outcome = Outcome.WIN
		deck.discard_hand()
		_set_phase(Phase.END)
		encounter_ended.emit(outcome)
	else:
		# Turn ends — discard remaining hand, ready for next turn.
		deck.discard_hand()


## Player concedes the encounter.
func concede() -> void:
	outcome = Outcome.LOSE
	deck.discard_hand()
	_set_phase(Phase.END)
	encounter_ended.emit(outcome)


func _set_phase(phase: Phase) -> void:
	current_phase = phase
	phase_changed.emit(phase)
