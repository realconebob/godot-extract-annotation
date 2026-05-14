class_name Moveable 
extends CharacterBody2D

#region constants
const _GROUP_NAME: String = "MOVABLE"
#endregion

#region variables
var pos: Vector2 = Vector2.ZERO
var vel: Vector2 = Vector2.ZERO
var acc: Vector2 = Vector2.ZERO
#endregion

#region functions
func do_movement_update(delta: float) -> void:
	pos += vel * delta
	vel += acc * delta


func _ready() -> void:
	add_to_group(_GROUP_NAME)

func _physics_process(delta: float) -> void:
	do_movement_update(delta)

	velocity = vel
	move_and_slide()
#endregion
