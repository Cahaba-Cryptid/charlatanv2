## Silas's stats for the current run. Owned by RunData.
##
## Three stats:
##   Blind Faith — shared pool for all supernatural costs (tithes, items, spells)
##   Channeling  — how many enchanted item properties Silas can use at once
##   Fortitude   — physical durability with a ratcheting soft cap
class_name PlayerStats extends Resource

signal blind_faith_changed(current: int)
signal channeling_changed(current: int)
signal fortitude_changed(current: int, soft_cap: int)
signal fortitude_cap_changed(soft_cap: int)
signal silas_died

## -- Blind Faith --
## Single shared pool. Tithes, item costs, spell fuel all draw from here.

@export var blind_faith: int = 0


## -- Channeling --
## Integer slot count for active enchanted item properties.

@export var channeling: int = 1


## -- Fortitude --
## Physical durability. Damage comes from encounter failures.
## Heals between encounters up to soft_cap, which ratchets down on failure.
## If current hits 0, Silas dies. Run over.

## Current fortitude. Takes damage, heals up to soft_cap.
@export var fortitude: int = 100

## The ratcheting ceiling. Decreases after each failure heal.
## Can be restored by rare items (at steep cost) or increased by boons.
@export var fortitude_soft_cap: int = 100

## The absolute maximum fortitude can reach (via boons, items, etc.)
## soft_cap and fortitude can never exceed this.
@export var fortitude_hard_cap: int = 100

## Fraction of soft_cap retained after healing from a failure.
@export var fortitude_heal_rate: float = 0.85


func add_blind_faith(amount: int) -> void:
	blind_faith += amount
	blind_faith_changed.emit(blind_faith)


## Returns true if the cost was paid, false if insufficient.
func spend_blind_faith(amount: int) -> bool:
	if blind_faith < amount:
		return false
	blind_faith -= amount
	blind_faith_changed.emit(blind_faith)
	return true


func set_channeling(value: int) -> void:
	channeling = value
	channeling_changed.emit(channeling)


## Apply damage to fortitude. Returns true if Silas survives.
func damage_fortitude(amount: int) -> bool:
	fortitude = maxi(0, fortitude - amount)
	fortitude_changed.emit(fortitude, fortitude_soft_cap)
	if fortitude <= 0:
		silas_died.emit()
		return false
	return true


## Heal after surviving a failure. Ratchets the soft cap down,
## then heals current up to the new cap.
func heal_after_failure() -> void:
	fortitude_soft_cap = roundi(fortitude_soft_cap * fortitude_heal_rate)
	fortitude_soft_cap = mini(fortitude_soft_cap, fortitude_hard_cap)
	fortitude = fortitude_soft_cap
	fortitude_cap_changed.emit(fortitude_soft_cap)
	fortitude_changed.emit(fortitude, fortitude_soft_cap)


## Heal between encounters without ratcheting (rest, safe travel, etc.)
func heal_to_cap() -> void:
	fortitude = fortitude_soft_cap
	fortitude_changed.emit(fortitude, fortitude_soft_cap)


## Restore the soft cap (rare items, at steep cost). Cannot exceed hard cap.
func restore_soft_cap(new_cap: int) -> void:
	fortitude_soft_cap = mini(new_cap, fortitude_hard_cap)
	fortitude_cap_changed.emit(fortitude_soft_cap)


## Increase the hard cap (boons, permanent upgrades). Raises soft cap with it.
func increase_hard_cap(amount: int) -> void:
	fortitude_hard_cap += amount
	fortitude_soft_cap = mini(fortitude_soft_cap + amount, fortitude_hard_cap)
	fortitude_cap_changed.emit(fortitude_soft_cap)
