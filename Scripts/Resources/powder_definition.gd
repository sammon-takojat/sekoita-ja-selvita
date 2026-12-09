class_name PowderDefinition
extends ReagentDefinition

@export var type: ResourceTypes.PowderTypes

@export var molar_mass: float
@export var density_g_per_ml: float

@export var is_base: bool = false
@export var is_strong: bool = true
@export var pka: float

@export var powder_color: Color
