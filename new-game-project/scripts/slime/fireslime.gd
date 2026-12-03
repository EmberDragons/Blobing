class_name fire

extends RigidBody2D
const EXPLOSION = preload("uid://g6hkghgckxom")
const EXPLOSION_SOUND = preload("uid://0s0r1ot0oyhi")

@export var max_velocity : float = 1000
@export var rotation_modif : float = 0.01
@export var mult : float = 1.4
var saved_velocity : Vector2

var follow:bool = false
var object_follow

var is_on_fire : bool = false

func _ready() -> void:
	linear_velocity += Vector2(1000,0)


func _process(delta: float) -> void:
	if follow: following(object_follow) 

func following(o:Node2D):
	global_position = o.global_position

func block(pos_follow) -> void:
	var t = linear_velocity
	saved_velocity = Vector2(-abs(t.x),t.y)
	linear_velocity = Vector2.ZERO
	
	freeze = true
	follow = true
	object_follow=pos_follow

func unblock() -> void:
	follow = false
	freeze = false
	linear_velocity = saved_velocity
	#acceleration
	accelerate()
	angular_velocity += (rotation_modif*randf_range(-1,1)*(linear_velocity.x+linear_velocity.y))


func _unhandled_input(event):
	if event is InputEventKey:
		if event.is_action_pressed("activate"):
			explode()

func explode():
	var exp = EXPLOSION_SOUND.instantiate()
	get_tree().current_scene.add_child(exp)
	get_tree().current_scene.find_child("cam").apply_shake(1)
	exp.pitch_scale = randf_range(0.9, 1.1)
	exp.play()
	is_on_fire = true
	visible = false
	spawn_explosion()

func die():
	queue_free()

func spawn_explosion():
	
	var b = EXPLOSION.instantiate()
	b.global_position = global_position
	get_tree().current_scene.add_child(b)
	die()


func accelerate():
	linear_velocity = Vector2(min(max_velocity,abs(linear_velocity.x*mult))*(int(linear_velocity.x>0)-0.5)*2,
	min(max_velocity,abs(linear_velocity.y*mult))*(int(linear_velocity.y>0)-0.5)*2)

func _on_body_collided(body: Node) -> void:
	#acceleration
	var sound = get_node(^"/root/scene/blob")
	sound.play()
	accelerate()
	angular_velocity += (rotation_modif*randf_range(-1,1)*(linear_velocity.x+linear_velocity.y))
