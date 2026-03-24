extends Node2D

@onready var playerposition = get_tree().get_first_node_in_group("jugador")
var playXY: Vector2


func _process(delta: float) -> void:
#comprobacion de posicion de jugador
	print(playerposition)
	if playerposition != null:
		playXY = playerposition.global_position
		print(playXY)
	else:
		playerposition = get_tree().get_first_node_in_group("jugador")
		print(playerposition)
	
	#----------------------------------------
	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	var atack = 0
	var parpos = self.get_parent().get("global_position")
	
	match atack:
			0: 
				var at1 = create_tween()
				position = parpos
				at1.tween_property(self, "global_position", Vector2(250,300), 1)
				playXY = playerposition.global_position
				print(playXY)
				at1.tween_property(self, "global_position", Vector2(playXY.x,300), 1)
				await at1.finished
				if global_position.x != playXY.x:
					at1.tween_property(self, "global_position", Vector2(playXY.x,300), 1)

# Called every frame. 'delta' is the elapsed time since the previous frame.
