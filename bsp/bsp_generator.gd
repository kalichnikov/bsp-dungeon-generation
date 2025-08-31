class_name BSPGenerator
extends Node


@export_category("Room Requirements")
@export var min_room_size: Vector2i = Vector2i(5, 5)
@export var max_room_size: Vector2i = Vector2i(15, 15)


#generate subdivisions of rooms and return BSPDungeonInfo
func generate_rooms(size: Vector2i) -> BSPDungeonInfo:
	
	var starting_area: Rect2i = Rect2i(Vector2i(0,0), size)
	var result: BSPDungeonInfo = BSPDungeonInfo.new()
	result.root = BSPRoomNode.new(starting_area)
	
	var area_queue: Array[BSPRoomNode] = [result.root]
	#iterate through area queues splitting until there's no more
	while !area_queue.is_empty():
		var current_area: BSPRoomNode = area_queue.pop_front()
		
		var split_rooms := split(current_area.room_info)
		
		for sub_area in split_rooms:
			var sub_room_node: BSPRoomNode = BSPRoomNode.new(sub_area)
			current_area.sub_division.push_back(sub_room_node)
			area_queue.push_back(sub_room_node) 
	
	return result


# given area of a dungeon, split into two parts based on min and max room size
func split(area: Rect2i) -> Array[Rect2i]:
	
	var is_split_vertical: bool = randi_range(0, 1) == 0
	
	var is_too_narrow := area.size.x < 2 * min_room_size.x
	var is_too_short := area.size.y < 2 * min_room_size.y
	
	if is_too_narrow || is_too_short:
		if !is_too_short:
			is_split_vertical = false
		elif !is_too_narrow:
			is_split_vertical = true
		else:
			#area too small to be subdivided
			return []
		
	
	var result: Array[Rect2i] = []
	
	if is_split_vertical:
		var split_x_position: int = randi_range(min_room_size.x, area.size.x - min_room_size.x)
		result.push_back(Rect2i(area.position, Vector2i(split_x_position, area.size.y)))
		result.push_back(Rect2i(area.position + Vector2i(split_x_position, 0), Vector2i(area.size.x - split_x_position, area.size.y)))
	else:
		var split_y_position: int = randi_range(min_room_size.y, area.size.y - min_room_size.y)
		result.push_back(Rect2i(area.position, Vector2i(area.size.x, split_y_position)))
		result.push_back(Rect2i(area.position + Vector2i(0, split_y_position), Vector2i(area.size.x, area.size.y - split_y_position)))
	
	return result
