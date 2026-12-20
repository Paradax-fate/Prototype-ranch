extends Node2D
class_name Map

@export var grid_size : Vector2i = Vector2i(10,10)

@export var cell_size : Vector2i = Vector2i(16, 16)
@export var tile_size : Vector2i = Vector2i(64, 64) 

const HEIGHT_MODIFIER := Vector2(-1,0.5) 
const WIDTH_MODIFIER := Vector2(1,0.5)

const DEFAULT_SIZE := Vector2i(1,1)

var grid: Dictionary[Vector2i,CellData]
@onready var tileMapGrid : TileMapLayer = $Grid

func _ready():
	create_grid()
	instance_cells()

func create_grid():
	grid.clear()
	for y in grid_size.y:
		for x in grid_size.x:
			grid[Vector2i(x,y)] = CellData.new(Vector2i(x,y),DEFAULT_SIZE, false)

func instance_cells():
	var roomPattern : TileMapPattern = tileMapGrid.tile_set.get_pattern(Enums.rooms.EMPTY)
	print("Pattern size ", roomPattern.get_size())
	for y in grid_size.y:
		for x in grid_size.x:
			tileMapGrid.set_pattern(Vector2i(x,y)*cell_size,roomPattern)
	
func calculate_position(x : int, y : int):
	var width : int = cell_size.x * tile_size.x
	var height : int = cell_size.y * tile_size.y
	@warning_ignore("integer_division")
	var cell_px := Vector2(width/2, height/2)
	var pos_x := x * cell_px * WIDTH_MODIFIER
	var pos_y := y * cell_px * HEIGHT_MODIFIER
	return pos_x + pos_y
	
func calculate_coords(world_pos: Vector2) -> Vector2i:
	var half := Vector2(cell_size * tile_size) / 2.0
	var top := Vector2(tile_size.x / 2.0, 0)
	var grid_to_world := Transform2D(half * WIDTH_MODIFIER, half * HEIGHT_MODIFIER, top)
	return Vector2i((grid_to_world.affine_inverse() * world_pos).floor())
	
