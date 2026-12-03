extends RigidBody3D
class_name Pipette

@export var capacity_ml: float = 10.0
@export var dispense_amount_ml: float = 0.05
@export var mesh: MeshInstance3D
var liquid: Liquid

@export var particle : CPUParticles3D

var some_position : Vector3

func use(object_in_los, collision_point : Vector3) -> void:
	if object_in_los and "reagent" in object_in_los and !liquid and object_in_los.is_liquid():
		liquid = object_in_los.remove_liquid(capacity_ml)
		liquid._mesh = mesh
	elif object_in_los and "reagent" in object_in_los and object_in_los.is_liquid():
		if liquid == null:
			return
		
		var sample = liquid.remove_liquid(dispense_amount_ml)

		object_in_los.add_liquid(sample)
		if liquid._fill_amount_ml <= 0.0001:
			liquid = null
	elif object_in_los is PH_Paper:
		if !liquid:
			return
		object_in_los.changeColor(liquid._pH, collision_point)

#for some reason it's necessary to store global position because otherwise in reload the position is off
func _physics_process(delta: float) -> void:
	some_position = global_position

func reload() -> void:
	if liquid == null:
		return
	
	liquid = null
	if !particle:
		return
		
	particle.global_position = some_position
	particle.emitting = true
