class_name LiquidTransition
extends Resource

@export var next_state: LiquidProductDefinition
@export_group("Conditions")
@export var conditions: Array[TransitionCondition] = []
@export_group("Processing")
@export_range(0.0, 3600.0, 0.1)
var required_duration_s: float = 0.0

func conditions_satisfied(context: ProcessContext) -> bool:
	if next_state == null:
		return false

	if conditions.is_empty():
		return false

	for condition in conditions:
		if condition == null:
			return false
		
		if not condition.is_satisfied(context):
			return false
	
	return true

func debug_summary(context: ProcessContext) -> String:
	var target_name := next_state.resource_path.get_file() if next_state != null else "NULL (missing next_state!)"
	var lines: PackedStringArray = ["Transition -> %s (conditions: %d)" % [target_name, conditions.size()]]

	for i in range(conditions.size()):
		var cond := conditions[i]
		if cond == null:
			lines.append("  [%d] FAIL | <null condition slot>" % i)
			continue

		var passed := cond.is_satisfied(context)
		var tag := "PASS" if passed else "FAIL"
		var detail := ""

		if cond is QuantityCondition:
			var cur := context.get_quantity(cond.quantity_key)
			detail = "Quantity(%s): stored=%.3f vs target=%.3f (op=%d)" % [cond.quantity_key, cur, cond.target_amount, cond.operator]
		elif cond is MeasurementCondition:
			var val: Variant = context.get_measurement(cond.measurement_key)
			detail = "Measurement(%s): stored=%s vs [%.2f .. %.2f]" % [cond.measurement_key, str(val), cond.min_value, cond.max_value]
		elif cond is ActionCondition:
			var act := context.is_action_active(cond.action_name)
			detail = "Action(%s): stored=%s vs expected=%s" % [cond.action_name, str(act), str(cond.expected_active)]
		else:
			detail = cond.get_script().get_global_name()

		lines.append("  [%d] %s | %s" % [i, tag, detail])

	lines.append("  Context quantities: %s" % str(context.quantities))
	lines.append("  Context measurements: %s" % str(context.measurements))
	return "\n".join(lines)
