# Describes a grid cell's coordinates, size, occupancy status, type, and room ID.
extends Resource
class_name CellData

var coords: Vector2i
var size: Vector2i
var occupied: bool
var type: Enums.Rooms
var room_id: int


func _init(initial_coords: Vector2i, initial_size: Vector2i, is_occupied: bool) -> void:
	self.coords = initial_coords
	self.size = initial_size
	self.occupied = is_occupied
	self.type = Enums.Rooms.EMPTY
	self.room_id = -1


func set_room_data(origin: Vector2i, room: Room, id: int, is_occupied: bool) -> void:
	self.type = room.type
	self.room_id = id
	self.coords = origin
	self.size = room.size
	self.occupied = is_occupied
