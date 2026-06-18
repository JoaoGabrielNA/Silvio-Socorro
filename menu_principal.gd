extends Control

func _ready():
	$VBoxContainer/Jogar.pressed.connect(_on_jogar_pressed)
	$VBoxContainer/Opcoes.pressed.connect(_on_opcoes_pressed)
	$VBoxContainer/Sair.pressed.connect(_on_sair_pressed)

func _on_jogar_pressed():
	get_tree().change_scene_to_file("res://scenes/mundo.tscn")

func _on_opcoes_pressed():
	print("Opções ainda não implementado")

func _on_sair_pressed():
	get_tree().quit()
