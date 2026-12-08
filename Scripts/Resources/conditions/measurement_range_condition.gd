class_name MeasurementRangeCondition
extends TransitionCondition

@export var measurement: StringName

@export var minimum: float = 0.0
@export var maximum: float = 0.0

func is_satisfied(context: ProcessContext) -> bool:
	var value = context.get_measurement(measurement)
	
	if value == null:
		return false

	return value >= minimum and value <= maximum
