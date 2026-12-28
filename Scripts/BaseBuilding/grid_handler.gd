#This script manages the grid layer for base building, updating tile patterns based on cell
#changes and grid updates.
extends TileMapLayer

@onready var grid: Grid = get_parent()


func _ready() -> void:
	grid.cell_changed.connect(_on_cell_changed)
	grid.grid_changed.connect(_on_grid_changed)


func _on_cell_changed(coords: Vector2i, _data: CellData) -> void:
	var temp_pattern = tile_set.get_pattern(_data.type)

	if coords != Vector2i(-1, -1):
		set_pattern(MapHelper.calculate_tile_coords(coords), temp_pattern)


func _on_grid_changed(_grid: Dictionary[Vector2i, CellData]) -> void:
	for coords in _grid.keys():
		var cell: CellData = _grid[coords]
		var temp_pattern = tile_set.get_pattern(cell.type)

		set_pattern(MapHelper.calculate_tile_coords(cell.coords), temp_pattern)
