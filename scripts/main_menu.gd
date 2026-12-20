extends Node3D

@onready var camera_pivot: Node3D = $CameraPivot

var rotation_speed = 8
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	camera_pivot.rotation_degrees.y += delta * rotation_speed
	


func _on_new_game_button_pressed() -> void:	
	Global.load_saved_game = false
	get_tree().change_scene_to_file("res://scenes/world.tscn") 

func _on_load_button_pressed() -> void:
	Global.load_saved_game = true
	get_tree().change_scene_to_file("res://scenes/world.tscn")
