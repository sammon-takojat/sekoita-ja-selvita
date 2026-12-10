class_name ProductStateMachine
extends RefCounted

signal state_changed(new_state: LiquidProductDefinition)

var current_state: LiquidProductDefinition
var _active_transition: LiquidTransition
var _elapsed_time := 0.0

var _debug_accum := 0.0

func _init(initial_state: LiquidProductDefinition) -> void:
	current_state = initial_state

func update(context: ProcessContext, delta: float) -> void:
	if current_state == null:
		return

	var matching_transition: LiquidTransition = null

	for transition in current_state.transitions:
		if transition.conditions_satisfied(context):
			matching_transition = transition
			break

	if matching_transition == null:
		_active_transition = null
		_elapsed_time = 0.0
		_debug_accum += delta
		#if _debug_accum >= 1.0:
		#	_debug_accum = 0.0
		#	for t in current_state.transitions:
		#		if t != null:
		#			print(t.debug_summary(context))
		return

	if matching_transition != _active_transition:
		_active_transition = matching_transition
		_elapsed_time = 0.0

	_elapsed_time += delta

	if _elapsed_time < matching_transition.required_duration_s:
		return
		
	current_state = matching_transition.next_state


	_active_transition = null
	_elapsed_time = 0.0

	state_changed.emit(current_state)
