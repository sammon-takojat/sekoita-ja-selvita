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
	if object_in_los is LiquidContainer:
		object_in_los.reagent.process_context.set_action("action:STIR", true)
		for child in object_in_los.get_children():
			if child.name == "StirPoint":
				drop_object.emit()
				
				anim_player.play("stir")
				
				collision_layer = 0
				collision_mask = 0
				global_position = child.global_position
				global_rotation = Vector3(0, 0, 0)
				freeze = true
				await get_tree().create_timer(2.0).timeout
				anim_player.stop()
				anim_player.animation_finished.emit("stir")


func _stop(anim_name: String) -> void:
	if anim_name == "stir":
		anim_player.play("RESET")
		pick_up_object.emit(self)
		freeze = false

func reset():
	collision_layer = 1 << 2
	collision_mask = 1
