class_name MeasurementCondition
extends TransitionCondition

@export var measurement_key: StringName
@export var min_value: float = -INF
@export var max_value: float = INF

func is_satisfied(context: ProcessContext) -> bool:
	var val: Variant = context.get_measurement(measurement_key)
	if val == null:
		return false
	var num := float(val)
	return num >= min_value and num <= max_value
