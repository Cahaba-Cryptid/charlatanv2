## Behavioral layer for Enfeld. Wires DoomData, BondData, DeckState, and
## PlayerStats together via signals. Lives as a node in the scene tree.
##
## Responsibilities:
##   - Advance bond passively (per encounter)
##   - Handle tithe payments (voluntary play + end-of-encounter settlement)
##   - Advance doom when tithes go unpaid
##   - Trigger revelation at bond threshold
##   - Emit signals for UI (tongue stage changes, doom warnings)
##
## Does NOT own the visual — that's the scene's job via signals.
class_name EnfeldSystem extends Node

signal tongue_stage_changed(stage: int)
signal revelation_occurred
signal tithe_paid(card: CardInstance, boon: BoonData)
signal tithe_unpaid(cost: int, doom_amount: int)
signal tithe_discarded_penalty(card: CardInstance, cap_reduction: int)

@export var data: EnfeldData
@export var deck: DeckState
@export var stats: PlayerStats

var _last_tongue_stage: int = 1


func _ready() -> void:
	if deck:
		deck.tithe_played.connect(_on_tithe_played)
		deck.tithe_discarded.connect(_on_tithe_discarded)


## Call at the start of each encounter. Bond grows passively.
func on_encounter_start() -> void:
	data.bond.add_points(1)
	_check_revelation()
	_check_tongue_stage()


## Handle voluntary tithe play — pay face value, grant boon.
func _on_tithe_played(card: CardInstance, boon: BoonData) -> void:
	if not stats:
		return
	var cost: int = card.data.cost
	if stats.spend_blind_faith(cost):
		# Tithe paid — grant the small boon if defined.
		if card.data.tithe_boon_value > 0:
			stats.add_blind_faith(card.data.tithe_boon_value)
		tithe_paid.emit(card, boon)
	else:
		# Can't afford even face value — doom advances.
		var doom_amount: int = cost
		data.doom.advance(doom_amount)
		tithe_unpaid.emit(cost, doom_amount)
	_check_tongue_stage()


## Handle tithe discarded from hand — fortitude soft cap penalty.
func _on_tithe_discarded(card: CardInstance, boon: BoonData) -> void:
	if not stats:
		return
	var penalty: int = card.data.tithe_discard_penalty
	if penalty > 0:
		stats.fortitude_soft_cap = maxi(0, stats.fortitude_soft_cap - penalty)
		stats.fortitude_cap_changed.emit(stats.fortitude_soft_cap)
		tithe_discarded_penalty.emit(card, penalty)
	_check_tongue_stage()


## Handle end-of-encounter tithe settlement. Connect this to
## EncounterState.tithe_settlement_due.
func on_tithe_settlement(card: CardInstance, boon: BoonData, penalized_cost: int) -> void:
	if not stats:
		return
	if stats.spend_blind_faith(penalized_cost):
		tithe_paid.emit(card, boon)
	else:
		# Can't afford — pay what you can, doom for the rest.
		var paid: int = stats.blind_faith
		stats.spend_blind_faith(paid)
		var unpaid: int = penalized_cost - paid
		data.doom.advance(unpaid)
		tithe_unpaid.emit(penalized_cost, unpaid)
	_check_tongue_stage()


## Call at the end of each encounter for post-encounter bookkeeping.
func on_encounter_end() -> void:
	_check_tongue_stage()


func _check_revelation() -> void:
	if not data.revelation_triggered and data.bond.level >= 3:
		data.revelation_triggered = true
		revelation_occurred.emit()


func _check_tongue_stage() -> void:
	var stage: int = data.doom.get_tongue_stage()
	if stage != _last_tongue_stage:
		_last_tongue_stage = stage
		tongue_stage_changed.emit(stage)
