# This script defines the Enums class, which contains various enumerations used in the game.
extends Node
class_name Enums

enum Type {
	FERTILITY,
	GESTATION,
	OFFSPRING,
	MUTATION,
	STABILITY,
	LIFESPAN,
	HEALTH,
	ENERGY,
}

enum Gender {
	NONE,
	FEMALE,
	MALE,
}

enum Dominacy {
	DOMINANT,
	RECESIVE,
}

enum Rooms {
	EMPTY,
	RANCH,
	LIQUID_TANK,
	DATA_CENTER,
}
