
extends Node
class_name Grid

const GRID_SIZE := Vector2i(10, 10)

var grid: Dictionary = {}

signal cell_changed(coords: Vector2i, data)

func _ready() -> void:
	_init_grid()

func _init_grid() -> void:
	grid.clear()

	for y in range(GRID_SIZE.y):
		for x in range(GRID_SIZE.x):
			var coords = Vector2i(x, y)
			var cell = CellData.new(
				coords,
				Vector2i(1, 1),
				false
			)
			grid[coords] = cell

func is_inside(x: int, y: int) -> bool:
	return x >= 0 and y >= 0 and x < GRID_SIZE.x and y < GRID_SIZE.y

func get_cell(x: int, y: int):
	if not _is_grid_inited():
		_init_grid()

	if not is_inside(x, y):
		return null

	var coords = Vector2i(x, y)
	return grid.get(coords)

func set_cell(x: int, y: int, value):
	if not _is_grid_inited():
		_init_grid()

	if not is_inside(x, y):
		return

	var coords = Vector2i(x, y)
	grid[coords] = value

	emit_signal("cell_changed", coords, value)

func _is_grid_inited() -> bool:
	return not grid.is_empty()
