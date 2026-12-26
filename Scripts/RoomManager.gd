
extends Node
class_name RoomManager

var room_catalog = room.new()
var next_instance_id: int = 1
var room_instances: Dictionary = {}

func create_room(
	room_type_id: int,
	origin: Vector2i,
	grid
) -> int:

	if not room_catalog.room_data.has(room_type_id):
		push_error("El tipo de habitacion no existe")
		return -1

	var data = room_catalog.room_data[room_type_id]

	var width = data["width"]
	var height = data["height"]
	var room_type = data["type"]

	# Comprobar todas las celdas antes de ocuparlas
	for x in range(width):
		for y in range(height):

			var coords = origin + Vector2i(x, y)

			if not grid.is_inside(coords.x, coords.y):
				return -1

			var cell: CellData = grid.get_cell(
				coords.x,
				coords.y
			)

			if cell == null or cell.occupied:
				return -1

	# Crear identificador de la habitacion
	var instance_id = next_instance_id
	next_instance_id += 1

	room_instances[instance_id] = {
		"room_type_id": room_type_id,
		"origin": origin,
		"width": width,
		"height": height
	}

   
	for x in range(width):
		for y in range(height):

			var coords = origin + Vector2i(x, y)

			var cell: CellData = grid.get_cell(
				coords.x,
				coords.y
			)

			cell.occupied = true
			cell.type = room_type
			cell.room_id = instance_id

			grid.set_cell(
				coords.x,
				coords.y,
				cell
			)

	return instance_id

func get_room(instance_id: int):
	if not room_instances.has(instance_id):
		return null

	return room_instances[instance_id]

func get_room_type(instance_id: int) -> int:
	if not room_instances.has(instance_id):
		return -1

	return room_instances[instance_id]["room_type_id"]
