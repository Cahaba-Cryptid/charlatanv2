## Starter set. Tends to roll 3. A 1 always becomes a 2.
## Never catastrophic, never great. Silas's first real magic object.
class_name WeightedD4Strategy extends RollStrategy

## Weights for faces 1-4. Skewed toward 3.
@export var weights: Array[float] = [0.1, 0.2, 0.5, 0.2]


func roll(bond_level: int) -> RollResult:
	var result := RollResult.new()
	var face: int = _weighted_pick()
	# Enchantment: a 1 always becomes a 2.
	if face == 1:
		face = 2
	result.draw_count = face
	result.flavor = "d4 → %d" % face
	return result


func get_roll_description() -> String:
	return "Roll weighted d4"


func _weighted_pick() -> int:
	var total: float = 0.0
	for w in weights:
		total += w
	var roll_val: float = randf() * total
	var cumulative: float = 0.0
	for i in range(weights.size()):
		cumulative += weights[i]
		if roll_val <= cumulative:
			return i + 1  # faces are 1-indexed
	return weights.size()
