class_name LiquidProductDefinition
extends Resource

@export var type: ResourceTypes.LiquidProductTypes
@export var display_name: String
@export var resulting_definition: Resource
@export var transitions: Array[LiquidTransition] = []
