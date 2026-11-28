extends Area2D


func _ready() -> void:
	
	if Memory.mondial_found:
		
		queue_free()



func colected(body: Node2D) -> void:
	
	if body.is_in_group("players"):
		
		Memory.mondial_found = true
		
		queue_free()
