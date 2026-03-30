## A boon and its permanently paired tithe cards.
## Adding a boon to the deck adds its tithes. Removing it removes them.
## The pairing is the unit of deck mutation — never separate.
##
## Each tithe card defines its own cost, discard penalty, and play boon
## on CardData. BoonData only controls the pairing and the end-of-encounter
## penalty multiplier for tithes held until settlement.
class_name BoonData extends Resource

## The boon card itself.
@export var boon_card: CardData

## Tithe cards that enter the deck alongside this boon. Fixed at creation.
@export var tithe_cards: Array[CardData] = []

## What resource Enfeld demands for tithes from this boon.
## Kept for future flexibility — currently always &"blind_faith".
@export var tithe_resource: StringName = &"blind_faith"

## Multiplier applied to tithe cost if held until end of encounter.
## e.g. 1.5 means a tithe with cost 4 becomes 6 at settlement.
@export var tithe_held_multiplier: float = 1.5
