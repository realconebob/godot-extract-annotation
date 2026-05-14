class_name BaseEntity
extends Node2D

#region constants
const _GROUP_NAME: String = "BASE_ENTITY"
#endregion

#region extracted variables
@extract var healable: Healable = Healable.new()
@extract var movable: Moveable = Moveable.new()
#endregion

#region functions
func _ready() -> void:
	add_to_group(_GROUP_NAME)
#endregion
