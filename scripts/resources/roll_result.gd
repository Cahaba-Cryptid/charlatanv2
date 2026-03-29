## The output of a Divination Set roll. Carries both the draw count
## and any side effects the set produced (archetype shifts, curses, etc.).
class_name RollResult extends RefCounted

## How many cards to draw this turn.
var draw_count: int = 0

## Optional: modifier to card types drawn (e.g. Tarot archetype shift).
## Empty means no type modification — just draw normally.
var type_modifier: StringName = &""

## Optional: side effect triggered by the roll (e.g. Dead Man's curse).
var side_effect: StringName = &""

## Optional: flavor text for UI ("The Fool — reversed").
var flavor: String = ""
