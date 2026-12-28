#temporary camera script for testing purposes, will be replaced with a more complex one later
extends Camera2D

@export var move_speed: float = 500.0
@export var zoom_speed: float = 0.1
@export var min_zoom: float = 0.5
@export var max_zoom: float = 3.0


func _process(delta: float) -> void:
	handle_movement(delta)


func _unhandled_input(event: InputEvent) -> void:
	handle_zoom(event)


func handle_movement(delta: float) -> void:
	# Uses Godot's built-in ui_* actions (Arrow keys by default)
	var direction := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")

	# Dividing by zoom.x keeps movement speed consistent regardless of zoom level
	position += direction * (move_speed / zoom.x) * delta


func handle_zoom(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			zoom_camera(zoom_speed)
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			zoom_camera(-zoom_speed)


func zoom_camera(amount: float) -> void:
	var new_zoom := zoom + Vector2(amount, amount)
	# Clamp prevents zooming too far in/out or inverting the camera
	zoom = new_zoom.clamp(Vector2(min_zoom, min_zoom), Vector2(max_zoom, max_zoom))
