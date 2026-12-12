extends Node2D


@export var columns: int = 10
@export var rows: int = 10
@export var cell_size: int = 64

var grid: Array = []

func _ready():
	create_grid()
	queue_redraw()


func create_grid():
	grid.clear()

	for y in range(rows):
		var row = []

		for x in range(columns):
			row.append(false)
		grid.append(row)


func _draw():

	for y in range(rows):
		for x in range(columns):

			var position = Vector2(
				x * cell_size,
				y * cell_size
			)

			var rect = Rect2(
				position,
				Vector2(cell_size, cell_size)
			)

			draw_rect(
				rect,
				Color(1.0, 1.0, 1.0, 0.965),
				true
			)

			draw_rect(
				rect,
				Color(0.831, 0.687, 0.078, 0.8),
				false,
				1.0
			)
