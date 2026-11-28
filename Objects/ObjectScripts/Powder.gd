extends Area2D


func _ready() -> void:
	
	if Memory.powder_found:
		
		queue_free()



func colected(body: Node2D) -> void:
	
	if body.is_in_group("players"):
		
		Memory.powder_found = true
		
		queue_free()
