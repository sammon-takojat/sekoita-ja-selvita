class_name QuantityCondition
extends TransitionCondition

@export var ingredient: StringName

@export var minimum: float = 0.0
@export var maximum: float = -1.0


func is_satisfied(context: ProcessContext) -> bool:

	var amount = context.get_quantity(ingredient)

	if amount < minimum:
		return false

	if maximum >= 0.0 and amount > maximum:
		return false

	return true
