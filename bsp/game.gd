extends Node2D

@onready var bsp_generator: BSPGenerator = $BSPGenerator

@export var dungeon_size: Vector2i = Vector2i(80, 72)

var dungeon_info: BSPDungeonInfo

func _ready() -> void:
	dungeon_info = bsp_generator.generate_rooms(dungeon_size)
	
