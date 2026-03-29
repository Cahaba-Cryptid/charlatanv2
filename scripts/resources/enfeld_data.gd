## Enfeld's persistent state — composes bond and doom as separate concerns.
## This Resource is the data layer. EnfeldSystem (Node) handles behavior.
##
## Enfeld is NOT an item. He is a parallel companion system.
## Bond accumulates passively. Doom tracks failure to pay tithes.
class_name EnfeldData extends Resource

@export var bond: BondData
@export var doom: DoomData

## Whether the revelation has occurred (Silas understands the deal).
## Triggers at bond level 3 per GDD tongue stage table.
@export var revelation_triggered: bool = false

## Blind Faith demanded per encounter at max bond.
@export var tithe_demand_per_encounter: int = 5


func _init() -> void:
	if not bond:
		bond = BondData.new()
		bond.thresholds = [0, 5, 15, 30, 50]
	if not doom:
		doom = DoomData.new()
