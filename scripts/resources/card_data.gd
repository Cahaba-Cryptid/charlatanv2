## Immutable card template. Defines what a card IS — not its runtime state.
## Create .tres files in the editor for each unique card design.
class_name CardData extends Resource

enum CardType {
	BASE,        ## Starter deck cards — always present
	BOON,        ## Acquired during run — paired with tithes
	TITHE,       ## Enfeld's cut — injected alongside boons
}

enum WorkingType {
	MAGIC,              ## Real sorcery
	PRESTIDIGITATION,   ## Fake magic / sleight of hand
	BLIND_FAITH,        ## Channeled sincere belief
	SOOTHSAYING,        ## Fortune telling / cold reading
}

@export var id: StringName
@export var card_name: String
@export var card_type: CardType
@export var working_type: WorkingType
@export_multiline var description: String
@export var art: Texture2D

## How much Skepticism this card drains when played. (Not used by tithes.)
@export var persuasion_power: int = 1

## Blind Faith cost to play this card.
@export var cost: int = 0

## For spells: how many uses before fully degraded. -1 = no degradation.
@export var max_uses: int = -1

## Tags for synergy / modifier hooks.
@export var tags: Array[StringName] = []

## -- Tithe-specific fields (only meaningful when card_type == TITHE) --

## Fortitude soft cap reduction if this tithe is discarded from hand.
@export var tithe_discard_penalty: int = 0

## Small boon granted when the player voluntarily plays (pays) this tithe.
## Freeform description for now — system hooks will resolve this later.
@export_multiline var tithe_boon_description: String = ""

## Flat value of the tithe boon (e.g. Blind Faith refund, +draw, etc.)
## Interpretation depends on tithe_boon_description / future boon system.
@export var tithe_boon_value: int = 0
