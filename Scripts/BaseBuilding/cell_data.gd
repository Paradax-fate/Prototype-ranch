
extends Resource
class_name CellData

var coords : Vector2i
var size : Vector2i
var occupied : bool
var type : Enums.rooms
var room_id : int

func _init(coords : Vector2i, size : Vector2i, occupied : bool) -> void:
	self.coords = coords
	self.size = size
	self.occupied = occupied
	self.type = Enums.rooms.EMPTY
	self.room_id = -1
