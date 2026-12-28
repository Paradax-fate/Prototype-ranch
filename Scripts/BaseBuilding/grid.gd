# This script defines the Grid class, which manages a grid of cells for base building. It
#initializes the grid, handles room loading, checks for overlaps, and emits signals when cells or
#the grid change.
extends Node
class_name Grid

const GRID_SIZE := Vector2i(10, 10)


#Data holders
@export var grid: Dictionary[Vector2i, CellData]
@export var room_list: Array[CellData] = []

@export var empty_room: Room

signal cell_changed(coords: Vector2i, data: CellData)
signal grid_changed(grid: Dictionary[Vector2i, CellData])


func _ready() -> void:
	_init_grid()


func _init_grid() -> void:
	grid.clear()

	for y in range(GRID_SIZE.y):
		for x in range(GRID_SIZE.x):
			var coords = Vector2i(x, y)
			var cell = CellData.new(coords, Vector2i(1, 1), false)
			grid[coords] = cell
	grid_changed.emit(grid)


func load_rooms(rooms: Array[CellData]) -> void:
	if not _is_grid_inited():
		_init_grid()

	if rooms.is_empty():
		return

	room_list.clear()
	room_list = rooms
	for room in room_list:
		grid[room.coords] = room

	grid_changed.emit(grid)


func check_room_overlap(origin: Vector2i, size: Vector2i) -> bool:
	for x in range(size.x):
		for y in range(size.y):
			var coords = origin + Vector2i(x, y)
			if not is_inside(coords):
				return true

			var cell: CellData = grid.get(coords)
			if cell.occupied:
				return true

	return false


func is_inside(vector: Vector2i) -> bool:
	var x = vector.x
	var y = vector.y
	return x >= 0 and y >= 0 and x < GRID_SIZE.x and y < GRID_SIZE.y


func get_cell(coords: Vector2i) -> CellData:
	if not _is_grid_inited():
		_init_grid()

	if not is_inside(coords):
		return null

	return grid.get(coords)


func set_cells(value: CellData):
	if not _is_grid_inited():
		_init_grid()

	if not is_inside(value.coords):
		return

	for x in range(value.size.x):
		for y in range(value.size.y):
			var coords = value.coords + Vector2i(x, y)

			grid[coords] = value

	if value.type != Enums.Rooms.EMPTY:
		room_list.append(value)
	else:
		room_list.erase(value)

	cell_changed.emit(value.coords, value)


func _is_grid_inited() -> bool:
	return not grid.is_empty()
