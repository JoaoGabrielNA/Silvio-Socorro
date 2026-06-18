extends Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Hud/DeathScreen/VBoxContainer/RestartButton.pressed.connect(_on_restart_pressed)
	$Hud/DeathScreen/VBoxContainer/MenuButton.pressed.connect(_on_menu_pressed)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_restart_pressed():
	get_tree().paused = false
	get_tree().reload_current_scene()

func _on_menu_pressed():
	get_tree().paused = false
	get_tree().change_scene_to_file("res://menu_principal.tscn")	


func _on_area_2d_body_entered(body):
	if body.name == "Player":
		get_tree().change_scene_to_file("res://scenes/fase2.tscn")
