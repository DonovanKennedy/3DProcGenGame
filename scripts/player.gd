extends CharacterBody3D

const walk_speed = 5.0
const dash_speed = 50.0
const JUMP_VELOCITY = 5.0
const sensitivity = 0.005

var SPEED = 5.0

@onready var camera := $Camera3D
@onready var dash_time := $DashTime


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _physics_process(delta: float) -> void:
	# Handle dashing
	if Input.is_action_just_pressed("dash") and dash_time.is_stopped():
		dash()
	if dash_time.is_stopped() and SPEED == dash_speed:
		SPEED = walk_speed
		dash_time.start(1.0)
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
		
	# Close game
	if Input.is_action_just_pressed("ui_cancel"):
		get_tree().quit()

	move_and_slide()
	
func _unhandled_input(event):
	if event is InputEventMouseMotion:
		#print("Mouse moved by: ", event.relative)
		apply_look(event.relative * sensitivity)
		
func apply_look(look: Vector2) -> void:
	rotate_y(-look.x)
	var pitch_dir := -1.0
	camera.rotate_x(look.y * pitch_dir)
	camera.rotation.x = clamp(camera.rotation.x, deg_to_rad(-89), deg_to_rad(89))
	
func dash():
	SPEED = dash_speed
	dash_time.start(0.1)
