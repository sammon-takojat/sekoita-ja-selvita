extends RigidBody3D
class_name FilterPaper
## Script for filter paper functions

@onready var filter = $"."
@onready var world_scene = get_tree().root

signal drop_object ## Signal for removing the filter paper from the players hand

func use(object_in_los: Node3D, _collision_point: Vector3) -> void:
	if object_in_los == null:
		return
	if object_in_los is not Funnel:
		return
	
	if object_in_los.has_node("Holder"):
		var holder = object_in_los.find_child("Holder")
		filter.reparent(object_in_los)
		filter.collision_mask = 0
		filter.global_position = holder.get_hold_position()
		filter.global_rotation = object_in_los.global_rotation
		filter.freeze = true
	
		drop_object.emit()

func reset():
	filter.reparent(world_scene.get_child(0))
	filter.freeze = false
	filter.collision_mask = 1
