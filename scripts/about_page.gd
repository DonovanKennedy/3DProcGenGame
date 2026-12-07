extends Node2D

@onready var title := $title_text
@onready var body := $body_text
@onready var maze_view := $HBoxContainer/SubViewportContainer/SubViewport
@onready var menu := $back
@onready var maze := $HBoxContainer/SubViewportContainer/Maze

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# Set page text
	title.push_font_size(50)
	body.push_font_size(20)
	title.add_text("About")
	body.add_text("In this game, you are lost in a spooky maze with a monster. Your only light source is a flashlight. Your only hope for survival is finding the door before the monster finds you.
This is an example of a random maze that you could be lost in. It changes every time you enter it. 
Test this yourself by pressing Enter.")
	menu.text = "Back to Menu"
	
	# Connect Button
	menu.pressed.connect(_menu)
	
	# Set viewport
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _menu():
	get_tree().change_scene_to_file("res://scenes/menu.tscn")
