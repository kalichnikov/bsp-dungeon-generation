class_name BSPRoomNode
extends Resource

@export var room_info: Rect2i
@export var sub_division: Array[BSPRoomNode]

func _init(_room_info: Rect2i) -> void:
	room_info = _room_info
	sub_division = []
