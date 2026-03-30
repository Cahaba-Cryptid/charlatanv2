## Runtime deck state. Manages draw/discard/hand piles and enforces
## atomic boon/tithe pairing. All deck mutation goes through public methods.
##
## RULE: Never add or remove boon/tithe cards individually.
## Use add_boon() and remove_boon() — they handle the pairing.
##
## Hand persists across turns within an encounter. Cards accumulate.
## Hand size is capped — excess must be discarded by the player.
class_name DeckState extends Resource

signal cards_drawn(cards: Array[CardInstance])
signal card_played(card: CardInstance)
signal card_discarded(card: CardInstance)
signal tithe_played(card: CardInstance, boon: BoonData)
signal tithe_discarded(card: CardInstance, boon: BoonData)
signal boon_added(boon: BoonData)
signal boon_removed(boon: BoonData)
signal deck_shuffled
signal hand_full  ## Emitted when a draw would exceed hand size cap.

## -- Piles (private by convention — mutate through methods only) --

var _draw_pile: Array[CardInstance] = []
var _hand: Array[CardInstance] = []
var _discard_pile: Array[CardInstance] = []

## Active boons and their card instances, for atomic removal.
## Key: BoonData, Value: Array of CardInstances (boon + its tithes).
var _boon_card_map: Dictionary = {}

## -- Hand size --

## Maximum cards the hand can hold. Driven by Channeling stat externally.
@export var hand_size_cap: int = 5

# -- Read-only access --

var draw_pile_size: int:
	get: return _draw_pile.size()

var hand: Array[CardInstance]:
	get: return _hand

var hand_size: int:
	get: return _hand.size()

var hand_space: int:
	get: return maxi(0, hand_size_cap - _hand.size())

var discard_pile_size: int:
	get: return _discard_pile.size()

var active_boons: Array[BoonData]:
	get: return _boon_card_map.keys() as Array[BoonData]


# -- Setup --

## Initialize deck with base cards (no boons yet).
func initialize(base_cards: Array[CardData]) -> void:
	_draw_pile.clear()
	_hand.clear()
	_discard_pile.clear()
	_boon_card_map.clear()
	for card_data in base_cards:
		_draw_pile.append(CardInstance.from_data(card_data))
	shuffle()


# -- Boon/Tithe Atomic Mutation --

## Add a boon and its paired tithes to the deck atomically.
func add_boon(boon: BoonData) -> void:
	var instances: Array[CardInstance] = []
	# Create the boon card instance.
	var boon_instance: CardInstance = CardInstance.from_data(boon.boon_card)
	instances.append(boon_instance)
	_draw_pile.append(boon_instance)
	# Create each tithe card instance.
	for tithe_data in boon.tithe_cards:
		var tithe_instance: CardInstance = CardInstance.from_data(tithe_data)
		instances.append(tithe_instance)
		_draw_pile.append(tithe_instance)
	_boon_card_map[boon] = instances
	boon_added.emit(boon)


## Remove a boon and ALL its paired tithes from every pile atomically.
func remove_boon(boon: BoonData) -> void:
	if not _boon_card_map.has(boon):
		return
	var instances: Array = _boon_card_map[boon]
	for instance in instances:
		_draw_pile.erase(instance)
		_hand.erase(instance)
		_discard_pile.erase(instance)
	_boon_card_map.erase(boon)
	boon_removed.emit(boon)


# -- Core Draw/Play/Discard --

func shuffle() -> void:
	_draw_pile.shuffle()
	deck_shuffled.emit()


## Draw up to count cards, respecting hand size cap.
## Returns the cards actually drawn. Emits hand_full if cap reached.
func draw(count: int) -> Array[CardInstance]:
	var drawn: Array[CardInstance] = []
	for i in count:
		if hand_space <= 0:
			hand_full.emit()
			break
		if _draw_pile.is_empty():
			_reshuffle_discard()
		if _draw_pile.is_empty():
			break
		var card: CardInstance = _draw_pile.pop_back()
		_hand.append(card)
		drawn.append(card)
	cards_drawn.emit(drawn)
	return drawn


## Play a non-tithe card from hand. Moves to discard, spends a use if limited.
func play_from_hand(card: CardInstance) -> void:
	if card not in _hand:
		return
	_hand.erase(card)
	_discard_pile.append(card)
	if card.data.max_uses > 0:
		card.spend_use()
	card_played.emit(card)


## Play (pay) a tithe card voluntarily from hand. Moves to discard.
## The caller handles the Blind Faith cost and boon reward.
func play_tithe_from_hand(card: CardInstance) -> void:
	if card not in _hand:
		return
	if card.data.card_type != CardData.CardType.TITHE:
		return
	var owner_boon: BoonData = _find_boon_for_instance(card)
	_hand.erase(card)
	_discard_pile.append(card)
	tithe_played.emit(card, owner_boon)


## Discard a card from hand (player choice, e.g. over hand cap).
## If it's a tithe, emits tithe_discarded so the penalty can be applied.
func discard_from_hand(card: CardInstance) -> void:
	if card not in _hand:
		return
	_hand.erase(card)
	_discard_pile.append(card)
	if card.data.card_type == CardData.CardType.TITHE:
		var owner_boon: BoonData = _find_boon_for_instance(card)
		tithe_discarded.emit(card, owner_boon)
	else:
		card_discarded.emit(card)


## Get all tithe cards currently in hand.
func get_tithes_in_hand() -> Array[CardInstance]:
	var tithes: Array[CardInstance] = []
	for card in _hand:
		if card.data.card_type == CardData.CardType.TITHE:
			tithes.append(card)
	return tithes


## Discard entire hand (end of encounter cleanup).
func discard_hand() -> void:
	for card in _hand.duplicate():
		_discard_pile.append(card)
	_hand.clear()


# -- Internal --

func _reshuffle_discard() -> void:
	_draw_pile.append_array(_discard_pile)
	_discard_pile.clear()
	shuffle()


func _find_boon_for_instance(card: CardInstance) -> BoonData:
	for boon: BoonData in _boon_card_map:
		if card in _boon_card_map[boon]:
			return boon
	return null
