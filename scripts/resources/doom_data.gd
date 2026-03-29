## Enfeld's doom timer. Fills when tithes go unpaid.
## Run ends if full — Enfeld consumes Silas.
## Separate from bond — doom is punishment, bond is progression.
class_name DoomData extends Resource

signal doom_changed(current: int, maximum: int)
signal doom_critical  ## Emitted when doom crosses the critical threshold.
signal doom_full      ## Run over. Enfeld wins.

## Current doom accumulation.
@export var current: int = 0

## Maximum before consumption.
@export var maximum: int = 100

## Threshold (as fraction of max) where doom becomes critical (stage 4-5 tongue).
@export var critical_threshold: float = 0.75

var is_critical: bool:
	get: return current >= roundi(maximum * critical_threshold)

var is_full: bool:
	get: return current >= maximum

## Fraction 0.0-1.0 for UI (tongue stage mapping).
var ratio: float:
	get: return clampf(float(current) / float(maximum), 0.0, 1.0)


func advance(amount: int) -> void:
	var was_critical: bool = is_critical
	current = mini(current + amount, maximum)
	doom_changed.emit(current, maximum)
	if is_full:
		doom_full.emit()
	elif is_critical and not was_critical:
		doom_critical.emit()


func reduce(amount: int) -> void:
	current = maxi(current - amount, 0)
	doom_changed.emit(current, maximum)


## Maps doom ratio to tongue stage (1-5) per GDD.
func get_tongue_stage() -> int:
	if ratio < 0.2:
		return 1
	elif ratio < 0.4:
		return 2
	elif ratio < 0.6:
		return 3
	elif ratio < critical_threshold:
		return 4
	else:
		return 5
