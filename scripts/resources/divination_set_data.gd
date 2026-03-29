## A divination set — equipment that produces roll results for encounters.
## Composes BondData (shared leveling) and RollStrategy (unique mechanics).
## "Each acquisition has history. The player should remember where it came from."
class_name DivinationSetData extends Resource

@export var id: StringName
@export var set_name: String
@export_multiline var description: String
@export var icon: Texture2D

## The roll mechanic this set uses. Swap this Resource to change behavior entirely.
@export var strategy: RollStrategy

## Bond tracks relationship depth. Shared system, unique thresholds per set.
@export var bond: BondData

## Boons unlocked at each bond level. Index = bond level.
## Null entries mean no boon at that level.
@export var level_boons: Array[BoonData] = []

## Consequence descriptions per bond level (for UI/narrative).
## e.g. "The bones remember who cast them" at level 2.
@export var level_consequences: Array[String] = []


func roll() -> RollResult:
	var result: RollResult = strategy.roll(bond.level)
	bond.add_points(1)
	return result


## Returns the boon unlocked at the current bond level, or null.
func get_current_boon() -> BoonData:
	if bond.level < level_boons.size():
		return level_boons[bond.level]
	return null
