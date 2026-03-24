extends CharacterBody2D
@export var projectile: PackedScene

var speed = 200
var pos: Vector2 = position


func _physics_process(delta: float) -> void:
	
	
	# Movimiento
	var direction = Input.get_vector("ui_left","ui_right","ui_up","ui_down")
	
	#Focus
	if Input.is_key_pressed(KEY_SHIFT):
		speed = 100
	else:
		speed = 200
	
	
	velocity = direction * speed
	move_and_slide()
	
	#Animaciones
	if Input.is_action_pressed("ui_right"):
		
		$AnimatedSprite2D.play("right")
	elif Input.is_action_pressed("ui_left"):
		
		$AnimatedSprite2D.play("left")	
		
	else: 
		$AnimatedSprite2D.play("front")	
		
		
#Disparar
	
func _on_timer_timeout() -> void:
		if Input.is_key_pressed(KEY_Z):
		
			
			var bull = projectile.instantiate()
			get_parent().add_child(bull)
			bull.global_position = global_position
			bull.global_position += Vector2(0,-30)
 # Replace with function body.
		
