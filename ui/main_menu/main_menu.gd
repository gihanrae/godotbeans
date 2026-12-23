extends Control

var main_scene: PackedScene = preload("uid://0tpu6a7jnqqk")

@onready var single_player_button: Button = $VBoxContainer/SinglePlayerButton
@onready var multiplayer_button: Button = $VBoxContainer/MultiplayerButton
@onready var quit_button: Button = $VBoxContainer/QuitButton
@onready var option_button: Button = $VBoxContainer/OptionButton

@onready var multiplayer_menu_scene: PackedScene = load("uid://wnnjwe44du83")

var options_menu_scene: PackedScene = preload("uid://crt2hnr63pfq8")

func _ready() -> void:
	single_player_button.pressed.connect(_on_single_player_button_pressed)
	multiplayer_button.pressed.connect(_on_multiplayer_button_pressed)
	quit_button.pressed.connect(_on_quit_button_pressed)
	option_button.pressed.connect(_on_options_pressed)
	
	UIAudioManager.register_buttons([
		single_player_button,
		multiplayer_button,
		quit_button,
		option_button
	])

func _on_single_player_button_pressed():
	get_tree().change_scene_to_packed(main_scene)

func _on_multiplayer_button_pressed():
	get_tree().change_scene_to_packed(multiplayer_menu_scene)

func _on_quit_button_pressed():
	get_tree().quit()

func _on_options_pressed():
	var options_menu := options_menu_scene.instantiate()
	add_child(options_menu)
