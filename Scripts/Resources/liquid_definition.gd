class_name LiquidDefinition
extends ReagentDefinition

@export var type: ResourceTypes.LiquidTypes
@export var initial_product_state: LiquidProductDefinition

@export_range(0.0, 14.0, 0.01)
var pH: float = 7.0
