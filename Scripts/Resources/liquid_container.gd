class_name LiquidContainer extends RigidBody3D

@export var content : String
@export var pH := 7.0

@export var fill_amount_ml : float
var net_h_moles: float

@export var MAX_FILL_ML := 250.0
@export var EMPTY_MASS := 0.100
var FULL_LIQUID_MASS := MAX_FILL_ML / 1000.0
var reagent : Reagents

@export var mesh : MeshInstance3D

@onready var world_scene = get_tree().root
@onready var container = $"."

signal mass_changed
signal drop_object
signal remove_beaker_from_stand

func _ready():
	var fill_percent = fill_amount_ml / MAX_FILL_ML
	self.mass = lerp(0.0, MAX_FILL_ML/1000.0, fill_percent) + EMPTY_MASS
	var liquid := Liquid.new()
	liquid.initialize(fill_amount_ml, pH, MAX_FILL_ML, mesh)
	reagent = liquid
	
func calculate_mass(amount_ml: float):
	fill_amount_ml = clamp(
		fill_amount_ml + amount_ml,
		0.0,
		MAX_FILL_ML
	)
	var fill_percent = fill_amount_ml / MAX_FILL_ML
	
	mass = lerp(
		EMPTY_MASS,
		EMPTY_MASS + FULL_LIQUID_MASS,
		fill_percent
	)
	emit_signal("mass_changed")
	
func add_reagent(amount_ml: float, molarity: float, is_base: bool):
	reagent.add_reagent(amount_ml, molarity, is_base)
	
	calculate_mass(amount_ml)
	
func add_liquid(liquid: Liquid):
	var accepted_ml: float = reagent.add_liquid(liquid)
	calculate_mass(liquid._fill_amount_ml)
	fill_amount_ml = reagent._fill_amount_ml
	
func remove_liquid(amount_ml: float) -> Liquid:
	var removed: Liquid = reagent.remove_liquid(amount_ml)
	if removed != null:
		calculate_mass(-removed._fill_amount_ml)
	fill_amount_ml = reagent._fill_amount_ml
	return removed

func add_powder(incoming: Powder) -> float:
	var liquid := reagent as Liquid
	if liquid == null:
		return 0.0
	var dissolved := liquid.dissolve_powder(incoming)
	fill_amount_ml = liquid.get_fill_amount()
	mass = EMPTY_MASS + (liquid.get_total_contents_mass_g() / 1000.0)
	emit_signal("mass_changed")
	return dissolved
	
func is_liquid() -> bool:
	return true
	
func use(object_in_los: Node3D, _collision_point: Vector3) -> void:	
	if object_in_los == null:
		return
	var parent_node = object_in_los
	
	while parent_node != null:
		print("Parent node: ", parent_node)
		if parent_node.has_method("get_base_position") and !parent_node.beaker:
			print("Setting beaker: ", parent_node.beaker)
			var target_pos = parent_node.get_base_position()
			parent_node.set_container(container)
			drop_object.emit()
			container.reparent(parent_node)
			container.freeze = true
			container.global_position = target_pos
			container.global_rotation = Vector3(0, 0, 0)
			return
		elif parent_node.has_method("get_base_position") and parent_node.beaker != null and parent_node.funnel != null:
			print("Setting liquid beaker: ", parent_node.beaker)
			print("Setting liquid funnel: ", parent_node.funnel)
			var removed_liquid = container.remove_liquid(fill_amount_ml)
			print("Removed liquid: ", removed_liquid)
			parent_node.beaker.add_liquid(removed_liquid)
			return
		parent_node = parent_node.get_parent()
		

func reset():
	remove_beaker_from_stand.emit(container)
	container.reparent(world_scene.get_child(0))
	container.collision_mask = 1
