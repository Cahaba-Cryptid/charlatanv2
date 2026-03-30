## Shared bond system — composed into Enfeld, Divination Sets, and Relics.
## Tracks relationship depth with any bondable entity.
## Each owner defines its own thresholds and what happens at each level.
class_name BondData extends Resource

signal level_changed(new_level: int)

## Current accumulated bond points.
@export var points: int = 0

## Points required to reach each level. Index = level (0-based).
## e.g. [0, 10, 30, 60, 100] means level 0 at 0pts, level 1 at 10pts, etc.
## No defaults — each owner (Enfeld, divination sets, relics) must define its own.
@export var thresholds: Array[int] = []

## Current bond level (derived from points vs thresholds).
var level: int:
	get:
		var lvl: int = 0
		for i in range(thresholds.size()):
			if points >= thresholds[i]:
				lvl = i
		return lvl


func add_points(amount: int) -> void:
	var old_level: int = level
	points += amount
	if level != old_level:
		level_changed.emit(level)


func reset() -> void:
	points = 0
