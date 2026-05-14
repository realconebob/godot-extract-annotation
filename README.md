# Godot @extract

The `@extract` annotation exists because Godot lacks interfaces and multi-extension. The idea is simple: When
tagging a variable with the `@extract` annotation, the signature of the extracted variable is placed into the
parent class, and any attempts to use the signature defer to the variable

For example:

Class that should be extracted
```gdscript
class_name Moveable extends CharacterBody2D

var pos: Vector2 = Vector2.ZERO
var vel: Vector2 = Vector2.ZERO
var acc: Vector2 = Vector2.ZERO

func do_movement_update(delta: float) -> void:
	pos += vel * delta
	vel += acc * delta

func _physics_process(delta: float) -> void:
	do_movement_update(delta)
	
# Rest of Movable implementation
```

Usage of `@extract`
```gdscript
class_name Player extends BaseEntity

@extract
var moveable: Movable = Movable.new()

var hp: float = 100:
	set(n):
		n = clampf(n, -1, 100)
		if hp != n:
			hp = n
			health_changed.emit(self, hp)
			
			if hp <= 0:
				died.emit(self)

# Rest of Player implementation
```

Result of extraction
```gdscript
class_name Player extends BaseEntity

#region Extracted Movable var "movable"
var moveable: Movable = Movable.new()
var pos: Vector2 = moveable.pos:
	set(n):
		moveable.pos = n
		pos = moveable.pos
	get:
		pos = movable.pos
		return pos
var vel: Vector2 = moveable.vel:
	set(n):
		moveable.vel = n
		vel = moveable.vel
	get:
		vel = movable.vel
		return vel
var acc: Vector2 = moveable.acc:
	set(n):
		moveable.acc = n
		acc = moveable.acc
	get:
		acc = movable.acc
		return acc

func do_movement_update(delta: float) -> void:
	pos += vel * delta
	vel += acc * delta
	
# Rest of Movable implementation
#endregion

var hp: float = 100:
	set(n):
		n = clampf(n, -1, 100)
		if hp != n:
			hp = n
			health_changed.emit(self, hp)
			
			if hp <= 0:
				died.emit(self)

# Rest of Player implementation
```

By ripping out a variable's class signature and deferring access to it, this functionally "extends" the class /
implements the same behavior

## Behavior and Limitations

- Only statically typed variables can be extracted
- The extracted signature can not be modified (as of now)
- The contents of native functions (`_ready()`, `_init()`, `_process()`, etc.) are not extracted
- Class contents prefixed with a `_` will not be extracted
  - Ex, `var _GROUP_NAME: String = "NAME"` will not be extracted
