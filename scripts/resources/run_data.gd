## All mutable state for a single run. This is the serializable root —
## saving a run means saving this Resource tree.
##
## Owns: deck, enfeld, stats, divination sets, currency, gun, narrative flags.
## Nothing outside RunData should hold authoritative run state.
class_name RunData extends Resource

## -- Core systems --

@export var deck: DeckState
@export var enfeld: EnfeldData
@export var stats: PlayerStats

## -- Divination sets --

## All sets the player currently owns.
@export var owned_sets: Array[DivinationSetData] = []

## The set attuned for the next encounter. Must be in owned_sets.
@export var active_set: DivinationSetData

## -- The Gun --

## Remaining bullets. Starts at 5 (one spent in Act 1). Zero = gun is empty.
@export var gun_bullets: int = 5

## -- Currency --

## Starting funds per GDD: $9.09 → stored as cents to avoid float drift.
@export var money_cents: int = 909

## -- Narrative flags --

## Freeform flags for story beats, unlocks, and one-off triggers.
## Keys are StringNames for fast lookup. Values are Variants (bool, int, etc.)
## Examples: &"act1_complete", &"conjurer_killed", &"first_skip_available"
@export var narrative_flags: Dictionary = {}

## -- Run metadata --

@export var current_act: int = 1
@export var encounters_completed: int = 0


func _init() -> void:
	if not deck:
		deck = DeckState.new()
	if not enfeld:
		enfeld = EnfeldData.new()
	if not stats:
		stats = PlayerStats.new()


## -- Narrative flag helpers --

func set_flag(flag: StringName, value: Variant = true) -> void:
	narrative_flags[flag] = value


func get_flag(flag: StringName, default: Variant = false) -> Variant:
	return narrative_flags.get(flag, default)


func has_flag(flag: StringName) -> bool:
	return narrative_flags.has(flag)
