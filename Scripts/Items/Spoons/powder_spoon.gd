extends RigidBody3D
class_name PowderSpoon

@export var capacity_ml: float = 10.0
@export var dispense_amount_ml: float = 10.0
@export var mesh: MeshInstance3D

const GRAIN_UNIFORMS: Array[StringName] = [
	&"powder_color",
	&"grain_scale",
	&"grain_strength",
	&"grain_roughness_var",
]

var powder: Powder:
	set(value):
		powder = value
		_update_powder_visual()

func _ready() -> void:
	_update_powder_visual()

func use(object_in_los, collision_point: Vector3) -> void:
	var inLOS: bool = (object_in_los and "reagent" in object_in_los)
	if  inLOS and !powder and !object_in_los.is_liquid():
		powder = object_in_los.reagent.remove_powder(capacity_ml)
		powder._mesh = mesh
		_copy_powder_appearance(object_in_los)
		
	elif inLOS and powder and !object_in_los.is_liquid():
		var sample = powder.remove_powder(dispense_amount_ml)
		object_in_los.add_powder(sample)
		
		powder = null
	elif inLOS and powder and object_in_los.is_liquid():
		if powder == null:
			return
		
		var sample = powder.remove_powder(dispense_amount_ml)

		object_in_los.add_powder(sample)
		if powder._mass_g <= 0.0001:
			powder = null

func _update_powder_visual() -> void:
	if not mesh:
		return
	var mat := mesh.get_active_material(0) as ShaderMaterial
	if mat:
		mat.set_shader_parameter("has_powder", powder != null)
		
func _copy_powder_appearance(source_node: Node) -> void:
	if not mesh or not source_node:
		return
	var spoon_mat := mesh.get_active_material(0) as ShaderMaterial
	if not spoon_mat:
		return
	var source_mesh := _find_powder_mesh(source_node)
	if not source_mesh:
		return
	var source_mat := source_mesh.get_active_material(0) as ShaderMaterial
	if not source_mat:
		return
		
	for param in GRAIN_UNIFORMS:
		spoon_mat.set_shader_parameter(param, source_mat.get_shader_parameter(param))
	
func _find_powder_mesh(node: Node) -> MeshInstance3D:
	if node is MeshInstance3D and node.get_active_material(0) is ShaderMaterial:
		return node
	for child in node.get_children():
		var found := _find_powder_mesh(child)
		if found:
			return found
	return null
		
