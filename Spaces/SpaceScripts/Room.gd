extends Node

class_name Room

const ROOM_NAMES: Array = [
	
	[
		"res://Spaces/SpaceScenes/Level0/Rooms/full_no_clipble_front_wall_room.tscn",
		"res://Spaces/SpaceScenes/Level0/Rooms/Level0start.tscn",
		"res://Spaces/SpaceScenes/Level0/Rooms/holed_door_room.tscn",
		"res://Spaces/SpaceScenes/Level0/Rooms/great_hole_room.tscn",
		"res://Spaces/SpaceScenes/Level0/Rooms/surprise_dollface.tscn",
		"res://Spaces/SpaceScenes/Level0/Rooms/secret_exit.tscn"
	],
	
	[
		"res://Spaces/SpaceScenes/Level1/Rooms/level1start.tscn"
		
	]
]



func room_randomizer(level_number: int):
	
	get_tree().change_scene_to_file(ROOM_NAMES[level_number].pick_random())



func enter_door(body: Node2D) -> void:
	
	if body.is_in_group("players"):
		
		room_randomizer(0)



func player_walked_down_rampa(body: Node2D) -> void:

	if body.is_in_group("players"):
		
		room_randomizer(1)



func player_walked_up_rampa(body: Node2D) -> void:

	if body.is_in_group("players"):
		
		room_randomizer(1)
