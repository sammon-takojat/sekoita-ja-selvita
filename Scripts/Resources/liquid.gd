class_name Liquid extends Reagents

var _fill_amount_ml := 0.0
var _max_fill_ml := 0.0

var _pH := 0.0
var _net_h_moles: float
var max_solubility_g_per_ml: float = 0.5
var _dissolved_solute_g: float = 0.0
var _undissolved_powder: Powder = null

var _weak_species: Array[Dictionary] = []

var _liquid_mass_g: float = 0.0

var process_context := ProcessContext.new()
var state_machine: ProductStateMachine

var current_product_state: LiquidProductDefinition:
	get:
		if state_machine == null:
			return null

		return state_machine.current_state

signal product_state_changed(new_state: LiquidProductDefinition)

func initialize(initial_ml: float, liquid_definition: LiquidDefinition, max_fill_ml: float, mesh: MeshInstance3D) -> void:
	definition = liquid_definition

	_pH = liquid_definition.pH
	_max_fill_ml = max_fill_ml
	_mesh = mesh
	_fill_amount_ml = clampf(initial_ml, 0.0, _max_fill_ml)
	
	var start_density := liquid_definition.density_g_per_ml if liquid_definition != null else 1.0
	_liquid_mass_g = _fill_amount_ml * start_density
	
	if liquid_definition != null and liquid_definition.initial_product_state != null:
		state_machine = ProductStateMachine.new(liquid_definition.initial_product_state)
		state_machine.state_changed.connect(_on_product_state_changed)

	var h_concentration = pow(10.0, -_pH)
	var oh_concentration = pow(10.0, _pH - 14.0)
	
	var net_concentration = h_concentration - oh_concentration
	_net_h_moles = net_concentration * (_fill_amount_ml / 1000.0)
	
	if liquid_definition != null and liquid_definition.weak_species_molarity > 0.0 and _fill_amount_ml > 0.0:
		var weak_moles := liquid_definition.weak_species_molarity * (_fill_amount_ml / 1000.0)
		_merge_weak_species(weak_moles, liquid_definition.weak_species_pka, liquid_definition.weak_species_is_base)
		update_pH()
	
	if _fill_amount_ml > 0.0 and definition != null and definition.type != ResourceTypes.LiquidTypes.EMPTY and liquid_definition.initial_product_state != null:
		var key := StringName("liquid:" + str(ResourceTypes.LiquidTypes.keys()[definition.type]))
		process_context.set_quantity(key, _fill_amount_ml)
	
	_sync_context_measurements()
	
	var source_mat = _mesh.get_active_material(0)
	if not source_mat is ShaderMaterial:
		push_error("Mesh surface 0 does not use a ShaderMaterial!")
		return

	if not setup_visual(mesh):
		return
	
	update_visual()
	
func display_name() -> String:
	if !current_product_state:
		return definition.display_name
	else:
		return current_product_state.display_name
	
func tick(delta: float) -> void:
	if state_machine == null or _fill_amount_ml <= 0.0:
		return

	_sync_context_measurements()
	state_machine.update(process_context, delta)

func _sync_context_measurements() -> void:
	process_context.set_measurement(&"ph", _pH)
	process_context.set_measurement(&"volume_ml", _fill_amount_ml)
	process_context.set_measurement(&"total_mass_g", get_total_contents_mass_g())

func _on_product_state_changed(new_state: LiquidProductDefinition) -> void:
	if new_state != null and new_state.resulting_definition is LiquidDefinition:
		var new_def := new_state.resulting_definition as LiquidDefinition
		definition = new_def
		process_context.quantities.clear()
		if _fill_amount_ml > 0.0 and new_def.type != ResourceTypes.LiquidTypes.EMPTY:
			var key := StringName("liquid:" + str(ResourceTypes.LiquidTypes.keys()[new_def.type]))
			process_context.set_quantity(key, _fill_amount_ml)
	product_state_changed.emit(new_state)
	update_visual()
	

func initialize_from_contents(amount_ml: float, net_h_moles: float, capacity_ml: float) -> void:
	_fill_amount_ml = amount_ml
	var density = definition.density_g_per_ml if definition != null else 1.0
	_liquid_mass_g = amount_ml * density
	_net_h_moles = net_h_moles
	_max_fill_ml = maxf(capacity_ml, amount_ml)
	
	update_pH()
	update_visual()

func get_fill_amount() -> float:
	return _fill_amount_ml

func get_max_fill_ml() -> float:
	return _max_fill_ml

func update_visual() -> void:
	if _shader_mat == null:
		return

	var fill_percent = _fill_amount_ml / _max_fill_ml
	_shader_mat.set_shader_parameter("fill_amount", fill_percent)
	

func change_fill_amount(amount_ml: float) -> void:
	_fill_amount_ml = clamp(
		_fill_amount_ml + amount_ml,
		0.0,
		_max_fill_ml
	)
	
	update_visual()
	
	
func add_reagent(amount_ml: float, molarity: float, is_base: bool):
	var added_moles = (amount_ml / 1000.0) * molarity
	
	if is_base:
		_net_h_moles -= added_moles
	else:
		_net_h_moles += added_moles
	
	change_fill_amount(amount_ml)
	
	update_pH()

func remove_liquid(amount_ml: float) -> Liquid:
	var removed_amount = min(amount_ml, _fill_amount_ml)
	var fraction = removed_amount / _fill_amount_ml
	var removed_moles := 0.0
	var removed_liquid_mass = _liquid_mass_g * fraction
	var removed_solute_g = _dissolved_solute_g * fraction
	
	if _fill_amount_ml > 0.0:
		removed_moles = _net_h_moles * fraction
	
	_fill_amount_ml -= removed_amount
	_liquid_mass_g -= removed_liquid_mass
	_dissolved_solute_g -= removed_solute_g
	_net_h_moles -= removed_moles
	
	update_pH()
	update_visual()
	_sync_context_measurements()
	
	var sample := Liquid.new()
	sample.definition = definition
	sample.initialize_from_contents(removed_amount, removed_moles, amount_ml)
	sample._liquid_mass_g = removed_liquid_mass
	sample._dissolved_solute_g = removed_solute_g
	
	var active_state := current_product_state
	if active_state == null and definition != null:
		active_state = definition.initial_product_state
	if active_state != null:
		sample.state_machine = ProductStateMachine.new(active_state)
		
	for key in process_context.quantities.keys():
		var total_qty: float = process_context.get_quantity(key)
		var moved_qty: float = total_qty * fraction
		process_context.set_quantity(key, total_qty - moved_qty)
		if moved_qty > 0.0:
			sample.process_context.set_quantity(key, moved_qty)
	
	for i in range(_weak_species.size() - 1, -1, -1):
			var sp := _weak_species[i]
			var moved: float = sp.moles * fraction
			sp.moles -= moved
			if moved > 0.0:
				sample._weak_species.append({ "moles": moved, "pka": sp.pka, "is_base": sp.is_base })
			if sp.moles <= 1e-12:
				_weak_species.remove_at(i)
	
	return sample

func add_liquid(other: Liquid) -> float:
	if other == self or other._fill_amount_ml <= 0.0:
		return 0.0
	
	var available_capacity = _max_fill_ml - _fill_amount_ml
	var accepted_amount = minf(other._fill_amount_ml, maxf(available_capacity, 0.0))
	
	if accepted_amount <= 0.0:
		return 0.0
	
	var was_empty := _fill_amount_ml <= 0.0
	var fraction = accepted_amount / other._fill_amount_ml
	var transferred_moles = other._net_h_moles * fraction
	var other_density = other.definition.density_g_per_ml if other.definition != null else 1.0
	var transferred_liquid_mass = other._liquid_mass_g * fraction if other._liquid_mass_g > 0.0 else accepted_amount * other_density
	var transferred_solute_g = other._dissolved_solute_g * fraction
	
	_fill_amount_ml += accepted_amount
	_liquid_mass_g += transferred_liquid_mass
	_dissolved_solute_g += transferred_solute_g
	_net_h_moles += transferred_moles

	for i in range(other._weak_species.size() - 1, -1, -1):
		var sp := other._weak_species[i]
		var moved: float = sp.moles * fraction
		sp.moles -= moved
		if moved > 0.0:
			_merge_weak_species(moved, sp.pka, sp.is_base)
	
	if not other.process_context.quantities.is_empty():
		for key in other.process_context.quantities.keys():
			var moved_qty: float = other.process_context.get_quantity(key) * fraction
			if moved_qty > 0.0:
				process_context.set_quantity(key, process_context.get_quantity(key) + moved_qty)
	elif other.definition != null:
		var liq_key := StringName("liquid:" + str(ResourceTypes.LiquidTypes.keys()[other.definition.type]))
		process_context.set_quantity(liq_key, process_context.get_quantity(liq_key) + accepted_amount)

	if was_empty:
		if other.definition != null:
			definition = other.definition
		if other.current_product_state != null:
			if state_machine == null:
				state_machine = ProductStateMachine.new(other.current_product_state)
				state_machine.state_changed.connect(_on_product_state_changed)
			else:
				state_machine.current_state = other.current_product_state
			_on_product_state_changed(other.current_product_state)

	update_pH()
	update_visual()
	_sync_context_measurements()
	
	print(process_context.get_measurement(&"total_mass_g"))
	return accepted_amount

func update_pH():
	if _fill_amount_ml <= 0.0:
		_pH = 7.0
		return
	
	var volume_l = _fill_amount_ml / 1000.0
	var net_concentration: float = _net_h_moles / volume_l
	var kw: float = 1.0e-14
	
	if _weak_species.is_empty():
		var h_concentration = (
			net_concentration + sqrt(net_concentration * net_concentration + 4.0 * kw)
		) / 2.0
		
		_pH = -log(h_concentration) / log(10.0)
		return
		
	var low_ph := -1.0
	var high_ph := 15.0

	for _iter in range(50):
		var mid_ph := (low_ph + high_ph) * 0.5
		var h := pow(10.0, -mid_ph)
		var charge := h - (kw / h) - net_concentration

		for sp in _weak_species:
			var conc: float = sp.moles / volume_l
			var ka := pow(10.0, -sp.pka)
			if sp.is_base:
				# Weak base B + H+ <-> BH+ contributes +[BH+]
				charge += conc * (h / (h + ka))
			else:
				# Weak acid HA (or salt BH+X-) contributes -[A-]
				charge -= conc * (ka / (h + ka))

		if charge > 0.0:
			low_ph = mid_ph
		else:
			high_ph = mid_ph

	_pH = (low_ph + high_ph) * 0.5
	print(_pH)
	
func dissolve_powder(incoming: Powder) -> float:
	if incoming == null or incoming.get_mass_g() <= 0.0:
		return 0.0

	var total_g: float = incoming.get_mass_g()
	var max_solute_g: float = _fill_amount_ml * max_solubility_g_per_ml
	var remaining_capacity_g: float = maxf(max_solute_g - _dissolved_solute_g, 0.0)
	var mass_to_dissolve: float = minf(total_g, remaining_capacity_g)
	
	if mass_to_dissolve > 0.0:
		var dissolved_sample: Powder = incoming.remove_powder(mass_to_dissolve)
		_dissolved_solute_g += dissolved_sample.get_mass_g()
		_net_h_moles += dissolved_sample.get_net_h_moles()
		
		
		
		for sp in dissolved_sample.get_weak_species():
			_merge_weak_species(sp.moles, sp.pka, sp.is_base)

		update_pH()
	
	if incoming.definition != null:
		var pow_key := StringName("powder:" + str(ResourceTypes.PowderTypes.keys()[incoming.definition.type]))
		process_context.set_quantity(pow_key, process_context.get_quantity(pow_key) + mass_to_dissolve)
		

	# Store any oversaturated remainder as precipitate
	if incoming.get_mass_g() > 0.0:
		if _undissolved_powder == null:
			_undissolved_powder = Powder.new()
			_undissolved_powder.initialize(0.0, 1.0, 1.0, false, incoming.get_color(), _max_fill_ml)
		_undissolved_powder.add_powder(incoming)

	update_visual()
	return mass_to_dissolve
	
func get_total_contents_mass_g() -> float:
	var precipitate_g = _undissolved_powder.get_mass_g() if _undissolved_powder != null else 0.0
	return _liquid_mass_g + _dissolved_solute_g + precipitate_g
	
func _merge_weak_species(moles: float, pka: float, is_base: bool) -> void:
	if moles <= 0.0:
		return
	for sp in _weak_species:
		if sp.is_base == is_base and is_equal_approx(sp.pka, pka):
			sp.moles += moles
			return
	_weak_species.append({ "moles": moles, "pka": pka, "is_base": is_base })
