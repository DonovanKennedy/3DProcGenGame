extends Node3D

@onready var clock = $Timer

var done = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if done and clock.is_stopped():
		get_tree().change_scene_to_file("res://scenes/menu.tscn")


func _on_area_3d_body_entered(body: CharacterBody3D) -> void:
	done = true
	clock.start(1.0)
	
