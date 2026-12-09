class_name LiquidDefinition
extends ReagentDefinition

@export var type: ResourceTypes.LiquidTypes
@export var initial_product_state: LiquidProductDefinition

@export_range(0.0, 14.0, 0.01)
var pH: float = 7.0

@export_range(0.1, 5.0, 0.01)
var density_g_per_ml: float = 1.0

@export_group("weak")
@export var weak_species_molarity: float = 0.0
@export var weak_species_pka: float = 7.0
@export var weak_species_is_base: bool = false
