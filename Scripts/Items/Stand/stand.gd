extends Node3D
class_name Stand
## Script for stand functions

var beaker = null
var funnel = null

## This function returns the position of the "Ring" node.
func get_hold_position():
	var ring = self.find_child("Ring")
	var target_pos = ring.global_position
	return target_pos

func get_base_position():
	var base = self.find_child("Base")
	var target_pos = base.global_position
	return target_pos

func set_container(beaker):
	if !beaker.remove_beaker_from_stand.is_connected(remove_container):
		beaker.remove_beaker_from_stand.connect(remove_container)
	self.beaker = beaker

func set_funnel(funnel):
	if !funnel.remove_funnel_from_stand.is_connected(remove_funnel):
		funnel.remove_funnel_from_stand.connect(remove_funnel)
	self.funnel = funnel

func remove_container(container):
	if container == self.beaker:
		self.beaker = null
	
func remove_funnel():
	self.funnel = null
	
