class_name QuantityCondition
extends TransitionCondition

enum CompareOp { GREATER_OR_EQUAL, LESS_OR_EQUAL, APPROX_EQUAL }

@export var quantity_key: StringName
@export var target_amount: float = 0.0
@export var operator: CompareOp = CompareOp.GREATER_OR_EQUAL

func is_satisfied(context: ProcessContext) -> bool:
	#print("Stored=", context.quantities, " | Query=[", quantity_key, "] type=", typeof(quantity_key))
	var current: float = context.get_quantity(quantity_key)
	match operator:
		CompareOp.GREATER_OR_EQUAL:
			return current >= target_amount
		CompareOp.LESS_OR_EQUAL:
			return current <= target_amount
		CompareOp.APPROX_EQUAL:
			return is_equal_approx(current, target_amount)
	return false
