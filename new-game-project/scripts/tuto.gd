extends Node2D

func _process(delta: float) -> void:
		var c = Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)
		if c:
			if Score.tuto == 1:
				get_tree().change_scene_to_file("res://scenes/tuto/tuto_2.tscn")
			elif Score.tuto == 2:
				get_tree().change_scene_to_file("res://scenes/tuto/tuto_3.tscn")
			elif Score.tuto == 3:
				get_tree().change_scene_to_file("res://scenes/tuto/tuto_4.tscn")
			elif Score.tuto == 4:
				get_tree().change_scene_to_file("res://scenes/tuto/tuto_5.tscn")
			elif Score.tuto == 5:
				get_tree().change_scene_to_file("res://scenes/tuto/tuto_6.tscn")
			elif Score.tuto == 6:
				get_tree().change_scene_to_file("res://scenes/tuto/tuto_7.tscn")
			elif Score.tuto == 7:
				get_tree().change_scene_to_file("res://scenes/tuto/tuto_8.tscn")
			elif Score.tuto == 8:
				get_tree().change_scene_to_file("res://scenes/tuto/tuto_9.tscn")
			elif Score.tuto == 9:
				get_tree().change_scene_to_file("res://scenes/tuto/tuto_10.tscn")
			elif Score.tuto == 10:
				get_tree().change_scene_to_file("res://scenes/tuto/tuto_11.tscn")
			elif Score.tuto == 11:
				get_tree().change_scene_to_file("res://scenes/level_1.tscn")
				
			Score.tuto += 1
			
		var s = Input.is_key_pressed(KEY_S)
		if s:
			get_tree().change_scene_to_file("res://scenes/level_1.tscn")
			
func _unhandled_input(event):
	if event is InputEventKey:
		if event.is_action_pressed("activate"):
			if Score.tuto == 1:
				get_tree().change_scene_to_file("res://scenes/tuto/tuto_2.tscn")
			elif Score.tuto == 2:
				get_tree().change_scene_to_file("res://scenes/tuto/tuto_3.tscn")
			elif Score.tuto == 3:
				get_tree().change_scene_to_file("res://scenes/tuto/tuto_4.tscn")
			elif Score.tuto == 4:
				get_tree().change_scene_to_file("res://scenes/tuto/tuto_5.tscn")
			elif Score.tuto == 5:
				get_tree().change_scene_to_file("res://scenes/tuto/tuto_6.tscn")
			elif Score.tuto == 6:
				get_tree().change_scene_to_file("res://scenes/tuto/tuto_7.tscn")
			elif Score.tuto == 7:
				get_tree().change_scene_to_file("res://scenes/tuto/tuto_8.tscn")
			elif Score.tuto == 8:
				get_tree().change_scene_to_file("res://scenes/tuto/tuto_9.tscn")
			elif Score.tuto == 9:
				get_tree().change_scene_to_file("res://scenes/tuto/tuto_10.tscn")
			elif Score.tuto == 10:
				get_tree().change_scene_to_file("res://scenes/tuto/tuto_11.tscn")
			elif Score.tuto == 11:
				get_tree().change_scene_to_file("res://scenes/level_1.tscn")
				
			Score.tuto += 1
