## Gambler's deck. Draw a poker hand — hand rank determines draw count.
## "The better the hand, the more you have to work with."
class_name GamblersDeckStrategy extends RollStrategy

enum Suit { HEARTS, DIAMONDS, CLUBS, SPADES }

## Draw count per hand rank. Index matches _HandRank enum order.
const RANK_DRAWS: Array[int] = [
	1,  # High card
	2,  # Pair
	3,  # Two pair
	3,  # Three of a kind
	4,  # Straight
	4,  # Flush
	5,  # Full house
	5,  # Four of a kind
	6,  # Straight flush
]

## How many poker cards to draw for evaluation.
@export var hand_size: int = 5


func roll(bond_level: int) -> RollResult:
	var result := RollResult.new()
	var hand: Array[Vector2i] = _draw_poker_hand(hand_size)
	var rank: int = _evaluate_hand(hand)
	result.draw_count = RANK_DRAWS[rank]
	result.flavor = _rank_name(rank)
	return result


func get_roll_description() -> String:
	return "Draw a poker hand"


## Returns array of Vector2i(value 1-13, suit 0-3).
func _draw_poker_hand(count: int) -> Array[Vector2i]:
	var deck: Array[Vector2i] = []
	for suit in 4:
		for value in range(1, 14):
			deck.append(Vector2i(value, suit))
	deck.shuffle()
	var hand: Array[Vector2i] = []
	for i in count:
		hand.append(deck[i])
	return hand


func _evaluate_hand(hand: Array[Vector2i]) -> int:
	var values: Array[int] = []
	var suits: Array[int] = []
	for card in hand:
		values.append(card.x)
		suits.append(card.y)
	values.sort()

	var is_flush: bool = suits.count(suits[0]) == hand.size()
	var is_straight: bool = _check_straight(values)
	var counts: Dictionary = {}
	for v in values:
		counts[v] = counts.get(v, 0) + 1
	var count_values: Array = counts.values()
	count_values.sort()

	if is_straight and is_flush:
		return 8  # Straight flush
	if 4 in count_values:
		return 7  # Four of a kind
	if count_values == [2, 3]:
		return 6  # Full house
	if is_flush:
		return 5  # Flush
	if is_straight:
		return 4  # Straight
	if 3 in count_values:
		return 3  # Three of a kind
	if count_values.count(2) == 2:
		return 2  # Two pair
	if 2 in count_values:
		return 1  # Pair
	return 0  # High card


func _check_straight(sorted_values: Array[int]) -> bool:
	for i in range(1, sorted_values.size()):
		if sorted_values[i] != sorted_values[i - 1] + 1:
			# Ace-high straight check: A,10,J,Q,K
			if sorted_values == [1, 10, 11, 12, 13]:
				return true
			return false
	return true


func _rank_name(rank: int) -> String:
	const NAMES: Array[String] = [
		"High card", "Pair", "Two pair", "Three of a kind",
		"Straight", "Flush", "Full house", "Four of a kind",
		"Straight flush",
	]
	return NAMES[rank]
