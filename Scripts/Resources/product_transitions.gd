class_name ProductTransitions
extends Resource

@export var next_state: LiquidProductTypes

@export var conditions: Array[TransitionCondition] = []

@export_range(0.0, 3600.0, 0.1)
var required_duration_s: float = 0.0


func conditions_satisfied(context: ProcessContext) -> bool:

	if next_state == null:
		return false

	if conditions.is_empty():
		return false

	# All conditions must be satisfied.
	for condition in conditions:

		if condition == null:
			return false

		if not condition.is_satisfied(context):
			return false

	return true
