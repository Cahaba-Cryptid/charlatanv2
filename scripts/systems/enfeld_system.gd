## Behavioral layer for Enfeld. Wires DoomData, BondData, and DeckState
## together via signals. Lives as a node in the scene tree.
##
## Responsibilities:
##   - Advance bond passively (per encounter)
##   - Listen for tithe draws and track payment
##   - Advance doom when tithes go unpaid
##   - Trigger revelation at bond threshold
##   - Emit signals for UI (tongue stage changes, doom warnings)
##
## Does NOT own the visual — that's the scene's job via signals.
class_name EnfeldSystem extends Node

signal tongue_stage_changed(stage: int)
signal revelation_occurred
signal demanding_tithe(amount: int)
signal tithe_paid
signal tithe_unpaid(doom_amount: int)

@export var data: EnfeldData
@export var deck: DeckState

var _pending_tithes: int = 0
var _last_tongue_stage: int = 1


func _ready() -> void:
	if deck:
		deck.tithe_drawn.connect(_on_tithe_drawn)


## Call at the start of each encounter. Bond grows passively.
func on_encounter_start() -> void:
	data.bond.add_points(1)
	_pending_tithes = 0
	_check_revelation()
	_check_tongue_stage()

	# At max bond, Enfeld demands Blind Faith after every encounter.
	if data.bond.level >= data.bond.thresholds.size() - 1:
		demanding_tithe.emit(data.tithe_demand_per_encounter)


## Call when the player pays a tithe (from UI or auto-pay system).
func pay_tithe(amount: int) -> void:
	_pending_tithes = maxi(0, _pending_tithes - amount)
	if _pending_tithes <= 0:
		tithe_paid.emit()


## Call at the end of each encounter. Unpaid tithes advance doom.
func on_encounter_end() -> void:
	if _pending_tithes > 0:
		var doom_amount: int = _pending_tithes
		data.doom.advance(doom_amount)
		tithe_unpaid.emit(doom_amount)
	_pending_tithes = 0
	_check_tongue_stage()


func _on_tithe_drawn(card: CardInstance, boon: BoonData) -> void:
	_pending_tithes += boon.tithe_cost


func _check_revelation() -> void:
	if not data.revelation_triggered and data.bond.level >= 3:
		data.revelation_triggered = true
		revelation_occurred.emit()


func _check_tongue_stage() -> void:
	var stage: int = data.doom.get_tongue_stage()
	if stage != _last_tongue_stage:
		_last_tongue_stage = stage
		tongue_stage_changed.emit(stage)
