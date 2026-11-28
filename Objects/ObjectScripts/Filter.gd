extends Area2D


func _ready() -> void:
	
	if Memory.filter_found:
		
		queue_free()



func colected(body: Node2D) -> void:
	
	if body.is_in_group("players"):
		
		Memory.filter_found = true
		
		queue_free()
