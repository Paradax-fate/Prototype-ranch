extends Node2D

var map: Map
var hovered_cell: Vector2i = Vector2i(-1, -1)


func _ready():
	map = get_parent() 

func _process(_delta):
	var mouse_position = to_local(get_global_mouse_position())
	
	var cell_coords = map.calculate_coords(mouse_position)
	#print("Cell coords: ", cell_coords)

	var cell_x = int(floor(mouse_position.x / map.cell_size.x))
	var cell_y = int(floor(mouse_position.y / map.cell_size.y))

	var new_cell = Vector2i(cell_x, cell_y)

	
	if cell_x >= 0 and cell_x < map.grid_size.x \
	and cell_y >= 0 and cell_y < map.grid_size.y:
		if hovered_cell != new_cell:
			hovered_cell = new_cell
			queue_redraw()
	else:
		if hovered_cell != Vector2i(-1, -1):
			hovered_cell = Vector2i(-1, -1)
			queue_redraw()


func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:

			if hovered_cell != Vector2i(-1, -1):
				print("Celda seleccionada: ", hovered_cell)


func _draw():
	if hovered_cell != Vector2i(-1, -1):

		var rect = Rect2(
			Vector2(hovered_cell) * map.cell_size.x,
			Vector2(map.cell_size.x, map.cell_size.y)
		)

		draw_rect(
			rect,
			Color(0.922, 0.511, 0.766, 0.3),
			true
		)

		draw_rect(
			rect,
			Color(0.2, 1.0, 0.3, 1.0),
			false,
			2.0
		)
