## Tarot deck. Draws an arcana card that modifies the TYPE of cards drawn,
## not just the count. Stacks with Blind Faith bonuses.
## "The arcana have opinions."
class_name TarotStrategy extends RollStrategy

## Major Arcana that have mechanical effects. Subset — not full 22.
## Each entry: [arcana_name, base_draw_count, type_modifier]
const ARCANA: Array = [
	[&"The Fool", 3, &"wild"],
	[&"The Magician", 4, &"magic"],
	[&"The High Priestess", 3, &"blind_faith"],
	[&"The Chariot", 4, &"prestidigitation"],
	[&"Death", 2, &"tithe"],
	[&"The Tower", 1, &"catastrophe"],
	[&"The Star", 5, &"magic"],
	[&"The Devil", 3, &"dark_pact"],
]

## At higher bond, reversed cards become possible.
@export var reversal_chance_per_level: float = 0.05


func roll(bond_level: int) -> RollResult:
	var result := RollResult.new()
	var arcana: Array = ARCANA.pick_random()
	var reversed: bool = randf() < (reversal_chance_per_level * bond_level)

	result.draw_count = arcana[1] as int
	result.type_modifier = arcana[2] as StringName
	result.flavor = "%s%s" % [arcana[0], " — reversed" if reversed else ""]

	# Reversed cards flip the modifier to something darker.
	if reversed:
		result.type_modifier = &"reversed"
		result.draw_count = maxi(1, result.draw_count - 1)

	return result


func get_roll_description() -> String:
	return "Draw from the arcana"
