extends Node2D
class_name Map

@export var grid_size : Vector2i = Vector2i(10,10)

var grid: Dictionary[Vector2i,CellData]
@onready var tileMapGrid : TileMapLayer = $Grid

func _ready():
	create_grid()
	instance_cells()

func create_grid():
	grid.clear()
	for y in grid_size.y:
		for x in grid_size.x:
			grid[Vector2i(x,y)] = CellData.new(MapHelper.calculate_tile_coords(Vector2i(x,y)),MapHelper.DEFAULT_SIZE, false)

func instance_cells():
	var roomPattern : TileMapPattern = tileMapGrid.tile_set.get_pattern(Enums.rooms.EMPTY)
	print("Pattern size ", roomPattern.get_size())
	for y in grid_size.y:
		for x in grid_size.x:
			tileMapGrid.set_pattern(MapHelper.calculate_tile_coords(Vector2i(x,y)),roomPattern)
	

	
