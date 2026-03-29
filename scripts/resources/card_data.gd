## Immutable card template. Defines what a card IS — not its runtime state.
## Create .tres files in the editor for each unique card design.
class_name CardData extends Resource

enum CardType {
	BASE,        ## Starter deck cards — always present
	BOON,        ## Acquired during run — paired with tithes
	TITHE,       ## Enfeld's cut — injected alongside boons
	GUN,         ## The Gun — bypasses encounter entirely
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

## How much Skepticism this card drains when played.
@export var persuasion_power: int = 1

## Resource cost to play (Magic, Blind Faith, etc. depending on working_type).
@export var cost: int = 0

## For spells: how many uses before fully degraded. -1 = no degradation.
@export var max_uses: int = -1

## Tags for synergy / modifier hooks.
@export var tags: Array[StringName] = []
