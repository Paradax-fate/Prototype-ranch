extends Node2D

var map: Map
var hovered_cell: Vector2i = Vector2i(-1, -1)


func _ready():
	map = get_parent() 

func _process(_delta):
	var mouse_position = to_local(get_global_mouse_position())

	var new_cell = MapHelper.calculate_coords(mouse_position)

	if new_cell.x >= 0 and new_cell.x < map.grid_size.x \
	and new_cell.y >= 0 and new_cell.y < map.grid_size.y:
		if hovered_cell != new_cell:
			hovered_cell = new_cell
	else:
		if hovered_cell != Vector2i(-1, -1):
			hovered_cell = Vector2i(-1, -1)


func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			var temp_patterm = map.tileMapGrid.tile_set.get_pattern(Enums.rooms.RANCH)

			if hovered_cell != Vector2i(-1, -1):
				map.tileMapGrid.set_pattern(MapHelper.calculate_tile_coords(hovered_cell),temp_patterm)
