class_name Healable
extends Node

#region constants
const _GROUP_NAME: String = "HEALABLE"
#endregion

#region signals
## Emitted when `max_health` changes
signal maxhealth_changed(this: Healable, old: float, new: float)
## Emitted when `health` changes
signal health_changed(this: Healable, old: float, new: float)
## Emitted `health` drops to or below 0
signal died(this: Healable)
## Emmited when `health` rieses above 0
signal revived(this: Healable)
#endregion

#region variables/properties
var alive: bool = true:
	set(n):
		if n == alive: return
		alive = n
		
		if alive: revived.emit(self)
		if !alive: died.emit(self)

var max_health: float = 100:
	set(n):
		n = maxf(-1, n)
		if n == max_health: return
		
		var old := max_health
		max_health = n
		maxhealth_changed.emit(self, old, max_health)
			
		if max_health < health:
			health = max_health

var health: float = 100:
	set(n):
		n = clampf(n, -1, max_health)
		if n == health: return
		
		var old := health
		health = n
		health_changed.emit(self, old, health)

		if alive and health <= 0: alive = false
		if !alive and health > 0: alive = true
#endregion

#region functions
## Damages health by `to_lose`
func damage(to_lose: float) -> float:
	health -= to_lose
	return health

## Heals health by `to_gain`
func heal(to_gain: float) -> float:
	health += to_gain
	return health

## Damages max health by `to_lose`
func damage_max(to_lose: float) -> float:
	max_health -= to_lose
	return max_health

## Heals max health by `to_gain`. Not to be confused with `heal_to_max`
func heal_max(to_gain: float) -> float:
	max_health += to_gain
	return max_health

## Sets `health` to `max_health`. Not to be confused with `heal_max`
func heal_to_max() -> float:
	health = max_health
	return health


func _ready() -> void:
	add_to_group(_GROUP_NAME)
#endregion
