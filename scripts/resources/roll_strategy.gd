## Base class for Divination Set roll mechanics.
## Each set subclasses this with its own logic.
## Designed for the Tarot/Gambler complexity, not just the d4.
class_name RollStrategy extends Resource

## Execute the roll. Override in subclasses.
## bond_level is passed in so the strategy can scale with bond.
func roll(bond_level: int) -> RollResult:
	var result := RollResult.new()
	result.draw_count = 1
	return result


## Display name for the roll mechanic (for UI).
func get_roll_description() -> String:
	return "Roll"
