extends Marker3D
class_name Holder
## The class represents a position on an object where other objects can be held.

var _object

func get_hold_position():
	return self.global_position

func set_object(object):
	if !object.remove.is_connected(remove_object):
		object.remove.connect(remove_object)
	self._object= object

func remove_object(object):
	self._object = null
