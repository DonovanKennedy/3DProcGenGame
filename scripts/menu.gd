extends Node2D

@onready var label := $HBoxContainer/VBoxContainer/RichTextLabel
@onready var level := $HBoxContainer/VBoxContainer/Level
@onready var credits := $HBoxContainer/VBoxContainer/Credits

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# reset mouse
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	
	# Set menu and button text
	label.push_font_size(50)
	label.add_text("Menu")
	level.text = "Play"
	credits.text = "Credits"
	
	# Connect buttons
	level.pressed.connect(_level)
	credits.pressed.connect(_credits)
	
func _level():
	get_tree().change_scene_to_file("res://scenes/level.tscn")
	
func _credits():
	get_tree().change_scene_to_file("res://scenes/GodotCredits.tscn")
