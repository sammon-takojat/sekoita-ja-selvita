extends RigidBody3D


@export var anim_player : AnimationPlayer
@export var anim_pivot : Node3D

var original_position : Vector3

@onready var world_scene = get_tree().root

signal drop_object
signal pick_up_object(object: Node3D)

func _ready() -> void:
	anim_player.animation_finished.connect(_stop)

func use(object_in_los: Node3D, _collision_point: Vector3) -> void:
	if not object_in_los:
		return
	
	drop_object.emit()
	
	anim_player.play("stir")
	
	reparent(object_in_los)
	collision_mask = 0
	global_position = object_in_los.global_position
	freeze = true

	
	var parent_node = object_in_los


func _stop(_anim_name: String) -> void:
	anim_player.play("RESET")
	pick_up_object.emit(self)

func reset():
	freeze = false
	reparent(world_scene.get_child(0), true)
	collision_mask = 1
	print("RESET")
