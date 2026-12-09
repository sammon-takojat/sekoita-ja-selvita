class_name LiquidContainer extends RigidBody3D

@export var liquid_definition: LiquidDefinition

var pH := 7.0

@export var fill_amount_ml : float
var net_h_moles: float

@export var MAX_FILL_ML := 250.0
@export var EMPTY_MASS := 0.100
var FULL_LIQUID_MASS := MAX_FILL_ML / 1000.0
var reagent : Reagents

@export var mesh : MeshInstance3D

@onready var world_scene = get_tree().root
@onready var container = $"."

var added: Array[ReagentDefinition] = []

signal mass_changed
signal drop_object
signal remove_beaker_from_stand
signal remove_bowl_from_heater

func _ready():
	pH = liquid_definition.pH
	var fill_percent = fill_amount_ml / MAX_FILL_ML
	self.mass = lerp(0.0, MAX_FILL_ML/1000.0, fill_percent) + EMPTY_MASS
	var liquid := Liquid.new()
	liquid.initialize(fill_amount_ml, liquid_definition, MAX_FILL_ML, mesh)
	reagent = liquid

func _process(delta: float) -> void:
	var liquid := reagent as Liquid
	if liquid != null:
		liquid.tick(delta)
		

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
	added.append(liquid.definition)
	return accepted_ml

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
	added.append(incoming.definition)
	return dissolved
	
func is_liquid() -> bool:
	return true

func use(object_in_los: Node3D, _collision_point: Vector3) -> void:
	if object_in_los == null:
		return
	var parent_node = object_in_los

	while not parent_node.has_node("Base"):
		parent_node = parent_node.get_parent()
		if parent_node == null:
			return
			


	if "beaker" in parent_node:
		if not parent_node.beaker:
			var base = parent_node.find_child("Base")
			container.reparent(parent_node)
			container.collision_mask = 0
			container.global_position = base.get_hold_position()
			container.global_rotation = Vector3(0, 0, 0)
			container.freeze = true

			if parent_node.has_method("set_container"):
				parent_node.set_container(container)

			reagent.process_context.set_action("action:FILTER", true)
			drop_object.emit()
			return

		if parent_node.beaker != null and parent_node.funnel != null:
			var allowed_amount = parent_node.beaker.add_liquid(reagent)
			container.remove_liquid(allowed_amount)
			return

	elif "Bowl" in container.name:
		if "bowl" in parent_node:
			if not parent_node.bowl:
				var base = parent_node.find_child("Base")
				container.reparent(parent_node)
				container.collision_mask = 0
				container.global_position = base.get_hold_position()
				container.global_rotation = Vector3(0, 0, 0)
				container.freeze = true

				if parent_node.has_method("set_bowl"):
					parent_node.set_bowl(container)

				drop_object.emit()
				return

func reset():
	remove_beaker_from_stand.emit(container)
	remove_bowl_from_heater.emit(container)
	container.reparent(world_scene.get_child(0))
	container.freeze = false
	container.collision_mask = 1
