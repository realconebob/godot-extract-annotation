class_name BaseEntity
extends Node2D

#region constants
const _GROUP_NAME: String = "BASE_ENTITY"
#endregion

#region extracted variables
var healable: Healable = Healable.new()

signal maxhealth_changed(this: Healable, old: float, new: float)
signal health_changed(this: Healable, old: float, new: float)
signal died(this: Healable)
signal revived(this: Healable)

var alive: bool = healable.alive:
	set(n):
		healable.alive = n
		alive = healable.alive
	get:
		alive = healable.alive
		return alive
var max_health: float = healable.max_health:
	set(n):
		healable.max_health = n
		max_health = healable.max_health
	get:
		max_health = healable.max_health
		return max_health
var health: float = healable.health:
	set(n):
		healable.health = n
		health = healable.health
	get:
		health = healable.health
		return health

func damage(to_lose: float) -> float: return healable.damage(to_lose)
func heal(to_gain: float) -> float: return healable.heal(to_gain)
func damage_max(to_lose: float) -> float: return healable.damage_max(to_lose)
func heal_max(to_gain: float) -> float: return healable.heal_max(to_gain)
func heal_to_max() -> float: return healable.heal_to_max()

func _healable__connect_signals() -> void:
	healable.maxhealth_changed.connect(func(_this: Healable, old: float, new: float) -> void: maxhealth_changed.emit(self, old, new))
	healable.health_changed.connect(func(_this: Healable, old: float, new: float) -> void: health_changed.emit(self, old, new))
	healable.died.connect(func(_this: Healable) -> void: died.emit(self))
	healable.revived.connect(func(_this: Healable) -> void: revived.emit(self))


var movable: Moveable = Moveable.new()

var pos: Vector2 = movable.pos:
	set(n):
		movable.pos = n
		pos = movable.pos
	get:
		pos = movable.pos
		return pos
var vel: Vector2 = movable.vel:
	set(n):
		movable.vel = n
		vel = movable.vel
	get:
		vel = movable.vel
		return vel
var acc: Vector2 = movable.acc:
	set(n):
		movable.acc = n
		acc = movable.acc
	get:
		acc = movable.acc
		return acc

func do_movement_update(delta: float) -> void:
	pos += vel * delta
	vel += acc * delta
#endregion

#region functions
func _ready() -> void:
	add_to_group(_GROUP_NAME)
	add_to_group(Moveable._GROUP_NAME)
	add_to_group(Healable._GROUP_NAME)
#endregion
