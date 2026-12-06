extends GridMap

const door = preload("res://scenes/door.tscn")

@export var maze_width: int = 10
@export var maze_height: int = 10

@export var dead_end_id: int = 1
@export var straight_id: int = 4
@export var corner_id: int = 0
@export var junction_id: int = 3
@export var crossroad_id: int = 2

const NORTH = 1
const EAST = 2
const SOUTH = 4
const WEST = 8

const DIRECTIONS = {
	NORTH: Vector2i(0, -1),
	EAST: Vector2i(1, 0),
	SOUTH: Vector2i(0, 1),
	WEST: Vector2i(-1, 0)
}

const OPPOSITE = {
	NORTH: SOUTH,
	EAST: WEST,
	SOUTH: NORTH,
	WEST: EAST
}

var maze: Dictionary = {}


func _ready():
	generate_maze()
	build_maze()
	
func _process(delta: float) -> void:
	
	if Input.is_action_just_pressed("ui_accept"):
		regenerate_maze()
	

func generate_maze():
	maze.clear()

	for x in range(maze_width):
		for z in range(maze_height):
			maze[Vector2i(x, z)] = 0

	var start = Vector2i(0, 0)
	var stack = [start]
	var visited = {start: true}

	while not stack.is_empty():
		var current = stack.back()
		var neighbors = []

		for direction in DIRECTIONS:
			var next = current + DIRECTIONS[direction]

			if maze.has(next) and not visited.has(next):
				neighbors.append(direction)

		if neighbors.is_empty():
			stack.pop_back()
			continue

		var direction = neighbors.pick_random()
		var next = current + DIRECTIONS[direction]

		# Connect the two cells in both directions.
		maze[current] |= direction
		maze[next] |= OPPOSITE[direction]

		visited[next] = true
		stack.append(next)
	
func build_maze():
	# Clear old state
	clear()
	var door_list = get_tree().get_nodes_in_group("doors")
	for door in door_list:
		door.queue_free()

	var exit = door.instantiate()
	exit.position = Vector3(2.385, 3.529, 1.927)
	get_parent().add_child(exit)
	exit.add_to_group("doors")

	var count = 0
	for cell in maze:
		count += 1
		
		if count == 1:
			if maze[cell] == 4:
				exit.position = Vector3(2.0, 3.529, 2.5)
				exit.rotation = Vector3(0, -PI/2, 0)
			print(maze[cell])
		
		var connections = maze[cell]
		var mesh_id = -1
		var rotation = 0

		match connections:
			# Dead ends
			1:
				mesh_id = dead_end_id
				rotation = 90
			2:
				mesh_id = dead_end_id
				rotation = 0
			4:
				mesh_id = dead_end_id
				rotation = 270
			8:
				mesh_id = dead_end_id
				rotation = 180

			# Straight hallways
			5:
				mesh_id = straight_id
				rotation = 270
			10:
				mesh_id = straight_id
				rotation = 180

			# Corners
			3:
				mesh_id = corner_id
				rotation = 270
			6:
				mesh_id = corner_id
				rotation = 180
			12:
				mesh_id = corner_id
				rotation = 90
			9:
				mesh_id = corner_id
				rotation = 0

			# T-junctions
			7:
				mesh_id = junction_id
				rotation = 270
			14:
				mesh_id = junction_id
				rotation = 180
			13:
				mesh_id = junction_id
				rotation = 90
			11:
				mesh_id = junction_id
				rotation = 0

			# Crossroads
			15:
				mesh_id = crossroad_id
				rotation = 0

		if mesh_id == -1:
			continue

		var basis = Basis(
			Vector3.UP,
			deg_to_rad(rotation)
		)

		var orientation = get_orthogonal_index_from_basis(
			basis
		)

		set_cell_item(
			Vector3i(cell.x, 0, cell.y),
			mesh_id,
			orientation
		)
		
func regenerate_maze():
	generate_maze()
	build_maze()
