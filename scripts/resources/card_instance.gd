## Runtime card — a specific copy of a CardData template with mutable state.
## Handles spell degradation, temporary buffs, and per-card tracking.
class_name CardInstance extends Resource

## The immutable template this instance is based on.
@export var data: CardData

## Remaining uses for degrading spells. Starts at data.max_uses.
## -1 means no degradation (mirrors CardData default).
@export var uses_remaining: int = -1

## Runtime persuasion modifier (buffs/debuffs from items, Blind Faith, etc.).
@export var persuasion_bonus: int = 0


static func from_data(card_data: CardData) -> CardInstance:
	var instance := CardInstance.new()
	instance.data = card_data
	instance.uses_remaining = card_data.max_uses
	return instance


## Effective persuasion after degradation and bonuses.
func get_persuasion() -> int:
	var base: int = data.persuasion_power + persuasion_bonus
	if data.max_uses <= 0:
		return base
	# Degradation: linear falloff. At 0 uses remaining, card is spent.
	if uses_remaining <= 0:
		return 0
	var ratio: float = float(uses_remaining) / float(data.max_uses)
	return maxi(1, roundi(base * ratio))


func spend_use() -> void:
	if uses_remaining > 0:
		uses_remaining -= 1


func is_spent() -> bool:
	return data.max_uses > 0 and uses_remaining <= 0
