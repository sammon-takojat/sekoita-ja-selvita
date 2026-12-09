extends Node3D
class_name Heater
## Script for heater functions

var bowl = null
var lid = null

func set_bowl(bowl):
	if !bowl.remove_bowl_from_heater.is_connected(remove_bowl):
		bowl.remove_bowl_from_heater.connect(remove_bowl)
	self.bowl = bowl
	lid = self.find_child("heater_spot_4")
	lid.visible = false
	self.bowl.reagent.process_context.set_action("action:HEAT", true)

func remove_bowl(bowl):
	if bowl == self.bowl:
		self.bowl.reagent.process_context.set_action("action:HEAT", false)
		self.bowl = null
		lid.visible = true
		
