extends GridMap

@onready var save_notification: Label = get_parent().find_child("SaveNotification")


const SAVE_PATH = "user://saved_level.dat"
var save_tween: Tween
var particle_scene = preload("res://scenes/particles.tscn")
var instance 


func _ready():
	if Global.load_saved_game:
		load_level()

func destroy_block(world_coordinate):
	var map_coordinate = local_to_map(world_coordinate)
	set_cell_item(map_coordinate, -1)
	instance = particle_scene.instantiate()
	instance.position = map_to_local(map_coordinate)
	add_child(instance)
	instance.emitting = true

func place_block(world_coordinate, block_index):
	var map_coordinate = local_to_map(world_coordinate)
	set_cell_item(map_coordinate, block_index)
	


func save_level() -> void:
	var save_data: Dictionary = {}
	# Loop through every non-empty cell in the GridMap
	for cell in get_used_cells():
		save_data[cell] = get_cell_item(cell)
	
	var file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	file.store_var(save_data)
	
	if save_notification:
		# Reset any active fade if you press Ctrl + S twice quickly
		if save_tween and save_tween.is_valid():
			save_tween.kill()
		
		# Reset text, make it visible, and set alpha back to 100% opaque
		save_notification.text = "Level saved to device!"
		save_notification.modulate.a = 1.0
		save_notification.visible = true
		
		# Create a tween: wait 1.5s, then fade out over 0.8s, then hide
		save_tween = create_tween()
		save_tween.tween_interval(1.5)
		save_tween.tween_property(save_notification, "modulate:a", 0.0, 0.8)
		save_tween.tween_callback(save_notification.hide)

func load_level() -> void:
	if not FileAccess.file_exists(SAVE_PATH):
		print("No save file found!")
		return
	
	var file = FileAccess.open(SAVE_PATH, FileAccess.READ)
	var save_data: Dictionary = file.get_var()
	
	clear() # Wipe the current GridMap clean
	for cell in save_data:
		set_cell_item(cell, save_data[cell])
	print("Level loaded!")


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("save_game"):
		save_level()
