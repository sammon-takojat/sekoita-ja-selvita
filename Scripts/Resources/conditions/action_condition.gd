class_name ActionCondition
extends TransitionCondition

@export var action: StringName
@export var required_active: bool = true

func is_satisfied(context: ProcessContext) -> bool:
	return context.is_action_active(action) == required_active
