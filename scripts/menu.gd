extends Node2D

@onready var label := $HBoxContainer/VBoxContainer/RichTextLabel
@onready var level := $HBoxContainer/VBoxContainer/Level
@onready var credits := $HBoxContainer/VBoxContainer/Credits
@onready var about := $HBoxContainer/VBoxContainer/about

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# reset mouse
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	
	# Set menu and button text
	label.push_font_size(40)
	label.add_text("Spooky Maze")
	level.text = "Play"
	credits.text = "Credits"
	about.text = "About"
	
	# Connect buttons
	level.pressed.connect(_level)
	credits.pressed.connect(_credits)
	about.pressed.connect(_about)
	
func _level():
	get_tree().change_scene_to_file("res://scenes/level.tscn")
	
func _credits():
	get_tree().change_scene_to_file("res://scenes/GodotCredits.tscn")
	
func _about():
	get_tree().change_scene_to_file("res://scenes/about.tscn")
