## NPC encounter target. Carries skepticism, gullibility, and belief profile.
class_name NPCData extends Resource

@export var id: StringName
@export var npc_name: String
@export var portrait: Texture2D

## Total Skepticism to drain to win the encounter.
@export var skepticism: int = 10

## 0.0 = trained skeptic, 1.0 = completely credulous.
@export var gullibility: float = 0.5

## What belief traditions resonate here (for matching/transgression).
@export var belief_tags: Array[StringName] = []
