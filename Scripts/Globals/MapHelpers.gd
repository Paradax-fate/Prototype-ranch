# This script defines the MapHelper class, which provides utility functions for calculating tile
# coordinates and positions on a grid-based map.
extends Node
class_name MapHelper

static var cell_size: Vector2i = Vector2i(16, 16)
static var tile_size: Vector2i = Vector2i(64, 64)

const HEIGHT_MODIFIER := Vector2(-1, 0.5)
const WIDTH_MODIFIER := Vector2(1, 0.5)

const DEFAULT_SIZE := Vector2i(1, 1)


static func calculate_tile_coords(mouse_coords: Vector2i) -> Vector2i:
	return Vector2i(mouse_coords.x, mouse_coords.y) * cell_size


static func calculate_position(coords: Vector2i) -> Vector2:
	var width: int = cell_size.x * tile_size.x
	var height: int = cell_size.y * tile_size.y
	@warning_ignore("integer_division")
	var cell_px := Vector2(width / 2, height / 2)
	var pos_x := coords.x * cell_px * WIDTH_MODIFIER
	var pos_y := coords.y * cell_px * HEIGHT_MODIFIER
	return pos_x + pos_y


static func calculate_coords(world_pos: Vector2) -> Vector2i:
	var half := Vector2(cell_size * tile_size) / 2.0
	var top := Vector2(tile_size.x / 2.0, 0)
	var grid_to_world := Transform2D(half * WIDTH_MODIFIER, half * HEIGHT_MODIFIER, top)
	return Vector2i((grid_to_world.affine_inverse() * world_pos).floor())
