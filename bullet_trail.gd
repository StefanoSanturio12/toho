extends Node2D
@export var projectile : PackedScene
@onready var playerposition = get_tree().get_first_node_in_group("jugador")
@onready var playerangle = get_tree().get_first_node_in_group("jugador")
var playXY: Vector2
var playAngle


#crea y enida los proyectiles
func createbull(rotation, vel,type = 0, movment = "static", size = 1):
	var proj = projectile.instantiate()
	get_parent().add_child(proj)
	proj.rotation_degrees = rotation
	proj.vel = vel
	proj.global_position = global_position



func _process(delta: float) -> void:
#comprobacion de posicion de jugador, ademas de su angulo
#conforme este objeto, luego lo transforma en  grados
	#print(playerposition)
	if playerposition != null:
		playXY = playerposition.global_position
		playerangle = global_position.angle_to_point(playXY)
		playerangle = rad_to_deg(playerangle)
		print(playXY)
	else:
		playerposition = get_tree().get_first_node_in_group("jugador")
		print(playerposition)
	
	#----------------------------------------
	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide()
	var atack = 0
	var parpos = self.get_parent().get("global_position")
	
	
	
	
	match atack:
			0: 
				await get_tree().create_timer(0.2).timeout
				
				
				danmaku_ray(23,4,playerangle)
				#var at1 = create_tween()
				#position = parpos
				#at1.tween_property(self, "global_position", Vector2(250,300), 1)
				#playXY = playerposition.global_position
				#print(playXY)
				#at1.tween_property(self, "global_position", Vector2(playXY.x,300), 1)
				#await at1.finished
				#if global_position.x != playXY.x:
				#	at1.tween_property(self, "global_position", Vector2(playXY.x,300), 1)
				for i in range(0,10):
					danmaku_circle(10,2)
					await get_tree().create_timer(0.2).timeout
				
				
				
# Called every frame. 'delta' is the elapsed time since the previous frame.







#Estilos de danmaku

func danmaku_circle(separation, velocity):
	for i in range(0, 360, separation):
		createbull(i, velocity)
	
func danmaku_machinegun(duration,velocity):
	for i in range(0, duration, 1):
		await get_tree().create_timer(0.1).timeout
		createbull(playerangle, velocity)
	

func danmaku_ray(duration,velocity, playerxy):
	for i in range(0, duration, 1):
		await get_tree().create_timer(0.1).timeout
		createbull(playerxy, velocity)		
