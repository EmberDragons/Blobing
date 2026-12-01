extends Node2D

@export var l_obj: Array[Node2D]
@export var l_str: Array[int]
var l_pos = []


var cam_pos : Vector2 :
	set(value):
		cam_pos = Vector2(max(0,min(value.x/maximum_w,1)), max(0,min(value.y/maximum_h,1)))

var maximum_w = ProjectSettings.get_setting("display/window/size/viewport_width")
var maximum_h = ProjectSettings.get_setting("display/window/size/viewport_height")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in range(len(l_obj)):
		l_pos.append(l_obj[i].position)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var previous = cam_pos
	cam_pos = get_viewport().get_mouse_position()
	move_stuff(cam_pos-previous)

func move_stuff(difference):
	for i in range(len(l_obj)):
		l_obj[i].position = l_pos[i]+cam_pos*l_str[i]
