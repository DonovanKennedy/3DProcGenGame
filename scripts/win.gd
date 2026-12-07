extends Node2D

@onready var title := $HBoxContainer/VBoxContainer/RichTextLabel
@onready var menu := $HBoxContainer/VBoxContainer/HBoxContainer/menu
@onready var retry := $HBoxContainer/VBoxContainer/HBoxContainer/retry

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# reset mouse
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	
	# Set text
	title.push_font_size(75)
	title.add_text("You Win!")
	menu.text = "Menu"
	retry.text = "Play Again"
	
	# Connect buttons
	menu.pressed.connect(_menu)
	retry.pressed.connect(_retry)

func _menu():
	get_tree().change_scene_to_file("res://scenes/menu.tscn")
	
func _retry():
	get_tree().change_scene_to_file("res://scenes/level.tscn")
