# This script manages the creation and tracking of rooms within a grid-based building system. It
#allows for room creation, checks for room overlaps, and retrieves room information based on
#instance IDs.
extends Node
class_name RoomManager

@export var room_catalog: Array[Room]
var next_instance_id: int = 1
@onready var grid: Grid = get_parent()


func create_room(room_type: Enums.Rooms, origin: Vector2i) -> int:
	if not has_room_type(room_type):
		push_error("This room type does not exist in the catalog")
		return -1

	var data = room_catalog[room_type]

	if grid.check_room_overlap(origin, data.size):
		push_error("This room overlaps with another room")
		return -1

	var instance_id = get_new_id()

	var cell: CellData = grid.get_cell(origin)
	cell.set_room_data(origin, data, instance_id, true)

	grid.set_cells(cell)

	return instance_id


func has_room_type(room_type: Enums.Rooms) -> bool:
	for room in room_catalog:
		if room.type == room_type:
			return true
	return false


func get_new_id() -> int:
	var id = next_instance_id
	next_instance_id += 1
	return id


func get_room(instance_id: int) -> bool:
	return grid.room_list.find_custom(
		func(cell):
			return cell.room_id == instance_id,
	) != null


func get_room_type(instance_id: int) -> Enums.Rooms:
	var cell = grid.room_list.find_custom(
		func(room_cell):
			return room_cell.room_id == instance_id,
	)
	return cell.type if cell else Enums.Rooms.EMPTY
