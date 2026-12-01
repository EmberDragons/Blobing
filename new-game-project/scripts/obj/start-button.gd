extends Polygon2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var c = Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)
	if c:
		get_tree().change_scene_to_file("res://scenes/tuto/tuto_1.tscn")
		
func _unhandled_input(event):
	if event is InputEventKey:
		if event.is_action_pressed("activate"):
			get_tree().change_scene_to_file("res://scenes/tuto/tuto_1.tscn")
	
