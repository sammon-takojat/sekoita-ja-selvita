class_name ProcessContext
extends RefCounted

var actions: Dictionary = {}

var measurements: Dictionary = {}

var quantities: Dictionary = {}

func set_action(action: StringName, active: bool) -> void:
	actions[action] = active


func is_action_active(action: StringName) -> bool:
	return actions.get(action, false)


func set_measurement(key: StringName, value: float) -> void:
	measurements[key] = value


func get_measurement(key: StringName) -> Variant:
	return measurements.get(key, null)


func set_quantity(key: StringName, value: float) -> void:
	quantities[key] = value


func get_quantity(key: StringName) -> float:
	return float(quantities.get(key, 0.0))
