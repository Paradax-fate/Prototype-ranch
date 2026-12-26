
extends Node

func _ready() -> void:

   
	var grid = Grid.new()
	add_child(grid)

	
	var manager = RoomManager.new()

	
	var room_id = manager.create_room(
		1,
		Vector2i(3, 3),
		grid
	)

	print("Habitacion creada: ", room_id)

   
	var cell: CellData = grid.get_cell(3, 3)

	print("--------------------")
	print("Coordenadas: ", cell.coords)
	print("Ocupada: ", cell.occupied)
	print("Tipo: ", cell.type)
	print("Room ID: ", cell.room_id)

	
	print("====================")
	print("Informacion de la habitacion:")
	print(manager.get_room(room_id))
