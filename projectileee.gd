extends Area2D
var vel = 10

func _physics_process(delta: float) -> void:
	
	position += transform.x * vel
	

	
