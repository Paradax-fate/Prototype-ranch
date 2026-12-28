#temporary script for testing purposes, will be replaced with a more complex one later
extends Node2D
@onready var grid: Grid = get_parent()
@onready var room_manager: RoomHandler = get_parent().get_node("RoomHandler")

@export var tile_type: Enums.Rooms = Enums.Rooms.RANCH
var hovered_cell: Vector2i = Vector2i(-1, -1)


func _process(_delta):
	var mouse_position = to_local(get_global_mouse_position())

	var new_cell = MapHelper.calculate_coords(mouse_position)

	if (
		new_cell.x >= 0 and new_cell.x < grid.GRID_SIZE.x \
				and new_cell.y >= 0
		and new_cell.y < grid.GRID_SIZE.y
	):
		if hovered_cell != new_cell:
			hovered_cell = new_cell
	else:
		if hovered_cell != Vector2i(-1, -1):
			hovered_cell = Vector2i(-1, -1)


func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			if hovered_cell != Vector2i(-1, -1):
				room_manager.create_room(tile_type, hovered_cell)
