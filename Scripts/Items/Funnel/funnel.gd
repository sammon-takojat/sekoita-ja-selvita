extends RigidBody3D
class_name Funnel
## Script for funnel functions

#@export var hold_point : Marker3D

@onready var world_scene = get_tree().root
@onready var funnel = $"."
signal drop_object ## Signal for removing the funnel from the players hand
signal remove_funnel_from_stand

## The function looks for get_hold_position method in the target object and
## calls it if found. Then sets the position of the funnel to the returned
## position and freezes it.
func use(object_in_los: Node3D, _collision_point: Vector3) -> void:	
	if object_in_los == null:
		return

	var parent_node = object_in_los

	while not parent_node.has_node("Holder"):
		parent_node = parent_node.get_parent()
		if parent_node == null:
			return

	var holder = parent_node.find_child("Holder")
	funnel.reparent(parent_node)
	funnel.collision_mask = 0
	funnel.global_position = holder.get_hold_position()
	funnel.global_rotation = Vector3(0, 0, 0)
	funnel.freeze = true
	
	if parent_node.has_method("set_funnel"):
		parent_node.set_funnel(funnel)
	
	drop_object.emit()
	
		
	
	#while parent_node != null:
		#if parent_node.has_method("get_hold_position"):
			#var target_pos = parent_node.get_hold_position()
			#parent_node.set_funnel(funnel)
			#drop_object.emit()
			#funnel.reparent(parent_node)
			#funnel.freeze = true
			#funnel.global_position = target_pos
			#funnel.global_rotation = Vector3(0, 0, 0)
			#return
		#parent_node = parent_node.get_parent()

func reset():
	remove_funnel_from_stand.emit()
	funnel.reparent(world_scene.get_child(0))
	funnel.freeze = false
	funnel.collision_mask = 1
