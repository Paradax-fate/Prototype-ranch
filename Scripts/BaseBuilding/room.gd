# This script defines the Room resource, which represents a room in the base building system. It
#includes properties for the room's size and type, allowing for easy identification and management
#of different room types within the grid.
extends Resource
class_name Room

@export var size: Vector2i

#The Rooms enum can be alredy be used as type id
@export var type: Enums.Rooms
