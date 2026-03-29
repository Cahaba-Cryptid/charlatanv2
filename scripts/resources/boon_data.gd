## A boon and its permanently paired tithe cards.
## Adding a boon to the deck adds its tithes. Removing it removes them.
## The pairing is the unit of deck mutation — never separate.
class_name BoonData extends Resource

## The boon card itself.
@export var boon_card: CardData

## Tithe cards that enter the deck alongside this boon. Fixed at creation.
@export var tithe_cards: Array[CardData] = []

## What Enfeld demands when a tithe from this boon is drawn.
@export var tithe_resource: StringName = &"blind_faith"

## Cost per tithe card when drawn.
@export var tithe_cost: int = 1
