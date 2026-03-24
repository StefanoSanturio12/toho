extends Node2D
@export var trail: PackedScene

func atack():
	var indicator = trail
	var ind = indicator.instantiate()
	print("pinga")
	
	get_parent().add_child(ind)
	ind.global_position = global_position
	
	
	pass

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
	var screenx = DisplayServer.window_get_max_size().x

	var start = create_tween()
	start.set_parallel()
	start.tween_property(self, "position", Vector2(250, 130), 3).set_trans(Tween.TRANS_CIRC	)
	start.play()
	await start.finished
	atack()
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
