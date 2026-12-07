extends CharacterBody3D

#Everything commented out in the code after this is part of
#The animation section, which is tied to the assets.

var target = null
const SPEED = 2.5
#var state_machine

@export var player_path: NodePath
@onready var nav_agent = $NavigationAgent3D
#@onready var anim_tree = $AnimationTree
#@onready var collision_shape = $CollisionShape3D
@onready var raycast = $RayCast3D

func _ready() -> void:
	target = get_node(player_path)
	#state_machine = anim_tree.get("parameters/playback")

func _physics_process(delta: float) -> void:
	#match state_machine.get_current_node():
	#	"Idle":
	#		Play Idle Animation
	#		raycast.look_at(player.global_position, Vector3.UP)
	#		if raycast.is_colliding():
	#			if raycast.get_collider() == target:
	#				anim_tree.set("parameters/conditions/Run", true)
	#	"Run":
	#		Play Run Animation
	#		All movement code goes in here
	
	velocity = Vector3.ZERO
	nav_agent.set_target_position(target.global_position)
	var next_nav_point = nav_agent.get_next_path_position()
	velocity = (next_nav_point - global_position).normalized() * SPEED
	
	look_at(Vector3(target.global_position.x, global_position.y, target.global_position.z), Vector3.UP)
	
	if get_slide_collision_count() > 0:
		var id = get_last_slide_collision()
		var collided = id.get_collider()
		if id is KinematicCollision3D && collided is CharacterBody3D:
			get_tree().change_scene_to_file("res://scenes/menu.tscn")
	
	move_and_slide()
