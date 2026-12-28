#Test script for the grid and room manager.
extends Node


func _ready() -> void:
	var grid = Grid.new()
	add_child(grid)

	var manager = RoomHandler.new()
	grid.add_child(manager)
	var room_id = manager.create_room(Enums.Rooms.RANCH, Vector2i(3, 3))

	print("Habitacion creada: ", room_id)

	var cell: CellData = grid.get_cell(Vector2i(3, 3))

	assert(cell.coords == Vector2i(3, 3), "wrong cell coords")
	assert(cell.occupied == true, "wrong cell occupied status")
	assert(cell.type == Enums.Rooms.RANCH, "wrong cell type")
