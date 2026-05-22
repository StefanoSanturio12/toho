extends Node2D
@export var trail: PackedScene
var spin = false
var newx : Vector2
var sy : float
var sx : float

var state: states = states.attack
enum states {
	flying,
	attack,
	melee,
	wait
}

func atack():
	var indicator = trail
	var ind = indicator.instantiate()
	print("pinga")
	
	get_parent().add_child(ind)
	ind.global_position = global_position
	
	
	pass

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	

	
	var delta = get_process_delta_time()
	rotation = 0.0

# comportamiento

	
			

	


	var start = create_tween()
	start.set_parallel()
	start.tween_property(self, "position", Vector2(250, 130), 3).set_trans(Tween.TRANS_CIRC	)
	start.play()
	await start.finished
	
	atack()
	await get_tree().create_timer(2).timeout
	state= states.flying
	
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
		queue_redraw()
		var screenx = DisplayServer.window_get_max_size().x
		
		
		
		
		#control de giro
		if spin == true:
			rotation += deg_to_rad(10)
		else:
			if rotation != 0:
				rotation = lerp(rotation, 0.0, 1.0)
				

		match state:
				states.flying:
					var tween = false
					var mov1 = create_tween()
					while tween == false:
						
						screenx = get_viewport().get_visible_rect().size
						sx = (randi_range(0,screenx.x))
						sy = (randi_range(0,200))
						newx = Vector2(sx,sy)
						print(newx, "newxxxx")
						tween = true
					
					
					mov1.tween_property(self, "position", newx, 3).set_trans(Tween.TRANS_QUINT)
					await get_tree().create_timer(3).timeout
					
					tween = false
					state = states.wait
						
				states.wait:
					
					state = states.flying
			
		
		
func _draw():
	#draw_line(Vector2.ZERO,to_local(newx),"RED",3.3,false)
	pass
