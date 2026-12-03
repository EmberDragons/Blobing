extends Node2D

var t : float = 0
var t_max : float
var goal : Vector2
var start : Vector2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if t<=0:
		t = randf_range(1,2)
		t_max=t
		goal = 5*Vector2(sin(Time.get_unix_time_from_system()*(t_max-1.5)),-sin(Time.get_unix_time_from_system()*(t_max-1.5)))
		start = position
	position = lerp(start, start+goal, 1-t/t_max)
	
	t-=delta
