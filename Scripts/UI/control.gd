class_name UIControl extends Control
## A script for controlling ui elements

@onready var instructions = $Instructions
@onready var sugarsyrup = $Sugarsyrup
@onready var set_content = $SetContent

## Sets the script to run even when the tree is paused
func _ready() -> void:
	self.process_mode = Node.PROCESS_MODE_ALWAYS

## Runs the handler every frame
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("Show_instructions"):
		toggle_instructions()
	if Input.is_action_just_pressed("show_sugarsyrup"):
		toggle_sugarsyrup()

## Handles showing and hiding instructions
func toggle_instructions() -> void:
	if instructions.visible:
		hide_instructions()
	else:
		if not get_tree().paused:
			show_instructions()

## Pauses the scene and displays the instructions
func show_instructions() -> void:
	get_tree().paused = true
	instructions.visible = true
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

## Hides the instructions, calls the reset function and unpauses the scene
func hide_instructions() -> void:
	instructions.visible = false
	instructions.reset_view()
	sugarsyrup.reset_view()
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	get_tree().paused = false

## Shows the set content window, pauses the scene and assigns object in
## raycast to the variable in set_contents script
func show_set_content(object_in_los) -> void:
	set_content.textfield.set_text(object_in_los.liquid_definition.display_name if object_in_los.is_liquid() else object_in_los.powder_definition.display_name)
	set_content.visible = true
	get_tree().paused = true
	set_content.object_in_los = object_in_los
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

## Hides set content and unpauses the scene
func hide_set_content() -> void:
	set_content.visible = false
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	get_tree().paused = false
	
## Handles showing and hiding sugar syrup instructions
func toggle_sugarsyrup() -> void:
	if sugarsyrup.visible:
		hide_sugarsyrup()
	else:
		if not get_tree().paused:
			show_sugarsyrup()
			
## Pauses the scene and displays the sugar syrup instructions
func show_sugarsyrup() -> void:
	get_tree().paused = true
	sugarsyrup.visible = true
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

## Hides the sugar syrup instructions, calls the reset function and unpauses the scene
func hide_sugarsyrup() -> void:
	sugarsyrup.visible = false
	sugarsyrup.reset_view()
	instructions.reset_view()
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	get_tree().paused = false
