extends Node2D

#variables for pieces
var i_tetromino: Array = [
	[Vector2i(0, 1), Vector2i(1, 1), Vector2i(2, 1), Vector2i(3, 1)], # 0 degrees
	[Vector2i(2, 0), Vector2i(2, 1), Vector2i(2, 2), Vector2i(2, 3)], # 90 degrees
	[Vector2i(0, 2), Vector2i(1, 2), Vector2i(2, 2), Vector2i(3, 2)], # 180 degrees
	[Vector2i(1, 0), Vector2i(1, 1), Vector2i(1, 2), Vector2i(1, 3)]  # 270 degrees
]
 
var t_tetromino: Array = [
	[Vector2i(1, 0), Vector2i(0, 1), Vector2i(1, 1), Vector2i(2, 1)], # 0 degrees
	[Vector2i(1, 0), Vector2i(1, 1), Vector2i(2, 1), Vector2i(1, 2)], # 90 degrees
	[Vector2i(0, 1), Vector2i(1, 1), Vector2i(2, 1), Vector2i(1, 2)], # 180 degrees
	[Vector2i(1, 0), Vector2i(0, 1), Vector2i(1, 1), Vector2i(1, 2)]  # 270 degrees
]
 
var o_tetromino: Array = [
	[Vector2i(0, 0), Vector2i(1, 0), Vector2i(0, 1), Vector2i(1, 1)], # All rotations are the same
	[Vector2i(0, 0), Vector2i(1, 0), Vector2i(0, 1), Vector2i(1, 1)], # All rotations are the same
	[Vector2i(0, 0), Vector2i(1, 0), Vector2i(0, 1), Vector2i(1, 1)], # All rotations are the same
	[Vector2i(0, 0), Vector2i(1, 0), Vector2i(0, 1), Vector2i(1, 1)]  # All rotations are the same
]
 
var z_tetromino: Array = [
	[Vector2i(0, 0), Vector2i(1, 0), Vector2i(1, 1), Vector2i(2, 1)], # 0 degrees
	[Vector2i(2, 0), Vector2i(1, 1), Vector2i(2, 1), Vector2i(1, 2)], # 90 degrees
	[Vector2i(0, 1), Vector2i(1, 1), Vector2i(1, 2), Vector2i(2, 2)], # 180 degrees
	[Vector2i(1, 0), Vector2i(0, 1), Vector2i(1, 1), Vector2i(0, 2)]  # 270 degrees
]
 
var s_tetromino: Array = [
	[Vector2i(1, 0), Vector2i(2, 0), Vector2i(0, 1), Vector2i(1, 1)], # 0 degrees
	[Vector2i(1, 0), Vector2i(1, 1), Vector2i(2, 1), Vector2i(2, 2)], # 90 degrees
	[Vector2i(1, 1), Vector2i(2, 1), Vector2i(0, 2), Vector2i(1, 2)], # 180 degrees
	[Vector2i(0, 0), Vector2i(0, 1), Vector2i(1, 1), Vector2i(1, 2)]  # 270 degrees
]
 
var l_tetromino: Array = [
	[Vector2i(2, 0), Vector2i(0, 1), Vector2i(1, 1), Vector2i(2, 1)], # 0 degrees
	[Vector2i(1, 0), Vector2i(1, 1), Vector2i(1, 2), Vector2i(2, 2)], # 90 degrees
	[Vector2i(0, 1), Vector2i(1, 1), Vector2i(2, 1), Vector2i(0, 2)], # 180 degrees
	[Vector2i(0, 0), Vector2i(1, 0), Vector2i(1, 1), Vector2i(1, 2)]  # 270 degrees
]
 
var j_tetromino: Array = [
	[Vector2i(0, 0), Vector2i(0, 1), Vector2i(1, 1), Vector2i(2, 1)], # 0 degrees
	[Vector2i(1, 0), Vector2i(2, 0), Vector2i(1, 1), Vector2i(1, 2)], # 90 degrees
	[Vector2i(0, 1), Vector2i(1, 1), Vector2i(2, 1), Vector2i(2, 2)], # 180 degrees
	[Vector2i(1, 0), Vector2i(1, 1), Vector2i(0, 2), Vector2i(1, 2)]  # 270 degrees
]


var tetrominoes: Array = [i_tetromino, t_tetromino, o_tetromino, z_tetromino,
 s_tetromino, l_tetromino, j_tetromino]

var all_tetrominos: Array = tetrominoes.duplicate()

#size of board we created
const COLS: int = 10
const ROWS: int = 20

#starting position of our game
const START_POSITION: Vector2i = Vector2i(5, 1)
var current_position: Vector2i

#tetromino data
var current_tetromino_type: Array
var next_tetromino_type: Array
var rotation_index: int = 0
var active_tetromino: Array = []

#tileset data (must match the tile id from tile set)
var tile_id = 0 
var piece_atlas: Vector2i
var next_piece_atlas: Vector2i

@onready var board_layer: TileMapLayer = $Board
@onready var active_layer: TileMapLayer = $Active

#part 2
const movement_directions: Array[Vector2i] = [Vector2i.LEFT, Vector2i.DOWN,
Vector2i.RIGHT]
var fall_timer: float = 0
var fall_interval: float = 1.0 #seconds
var fast_fall_multiplier: float = 10.0

#part 3
var display_location: Vector2i = Vector2i(15, 6)

#part 4
var score: int
const CLEAR_REWARD: int = 150
var is_game_running: bool

func _ready() -> void:
	start_new_game()

func start_new_game() -> void:
	score = 0
	$GameHUD/GameOverLabel.visible = false
	$GameHUD/StartGameButton.visible = false
	is_game_running = true
	clear_tetromino()
	clear_next_tetromino_preview()
	clear_board()
	current_tetromino_type = choose_tetromino()
	piece_atlas = Vector2i(all_tetrominos.find(current_tetromino_type), 0)
	next_tetromino_type = choose_tetromino()
	next_piece_atlas = Vector2i(all_tetrominos.find(next_tetromino_type), 0)
	initialize_tetromino()

func choose_tetromino() -> Array:
	var selected_tetromino: Array
	if not tetrominoes.is_empty():
		tetrominoes.shuffle()
		selected_tetromino = tetrominoes.pop_front()
	else:
		tetrominoes = all_tetrominos.duplicate()
		tetrominoes.shuffle()
		selected_tetromino = tetrominoes.pop_front()
	return selected_tetromino

func initialize_tetromino() -> void:
	current_position = START_POSITION
	active_tetromino = current_tetromino_type[rotation_index]
	render_tetromino(active_tetromino, current_position, piece_atlas)
	render_tetromino(next_tetromino_type[0], display_location, next_piece_atlas)

func render_tetromino(tetromino: Array, position: Vector2i, atlas: Vector2i) -> void:
	for block in tetromino:
		active_layer.set_cell(position + block, tile_id, atlas)

#part 2
func _physics_process(delta: float) -> void:
	if is_game_running:
		var move_direction = Vector2i.ZERO

		if Input.is_action_just_pressed("ui_left"):
			move_direction = Vector2i.LEFT
		elif Input.is_action_just_pressed("ui_right"):
			move_direction = Vector2i.RIGHT

		if move_direction != Vector2i.ZERO:
			move_tetromino(move_direction)

		if Input.is_action_just_pressed("ui_up"):
			rotate_tetromino()

		var current_fall_interval = fall_interval
		if Input.is_action_pressed("ui_down"):
			current_fall_interval /= fast_fall_multiplier

		fall_timer += delta
		if fall_timer >= current_fall_interval:
			move_tetromino(Vector2i.DOWN)
			fall_timer = 0

func move_tetromino(direction: Vector2i) -> void:
	if is_valid_move(direction):
		clear_tetromino()
		current_position += direction
		render_tetromino(active_tetromino, current_position, piece_atlas)
	else:
		if direction == Vector2i.DOWN:
			land_tetromino()
			check_rows()
			current_tetromino_type = next_tetromino_type
			piece_atlas = next_piece_atlas
			next_tetromino_type = choose_tetromino()
			next_piece_atlas = Vector2i(all_tetrominos.find(next_tetromino_type), 0)
			clear_next_tetromino_preview()
			initialize_tetromino()
			is_game_over()
		

func is_valid_move(new_poition: Vector2i) -> bool:
	for block in active_tetromino:
		if not is_within_bounds(current_position + block + new_poition):
			return false
	return true

func is_within_bounds(pos: Vector2i) -> bool:
	for block in active_tetromino:
		if pos.x <= 0 or pos.x >= COLS + 1 or pos.y <= 0 or pos.y >= ROWS + 1:
			return false
	
	var tile_id = board_layer.get_cell_source_id(pos)
	return tile_id == -1

func clear_tetromino() -> void:
	for block in active_tetromino:
		active_layer.erase_cell(current_position + block)

func rotate_tetromino() -> void:
	if is_valid_rotation():
		clear_tetromino()
		rotation_index = (rotation_index - 1) % 4
		active_tetromino = current_tetromino_type[rotation_index]
		render_tetromino(active_tetromino, current_position, piece_atlas)

func is_valid_rotation() -> bool:
	var next_rotation = (rotation_index + 1) % 4
	var rotated_tetronimo = current_tetromino_type[rotation_index]
	
	for block in rotated_tetronimo:
		if not is_within_bounds(current_position + block):
			return false
	return true

#part 3
func land_tetromino() -> void:
	for block in active_tetromino:
		active_layer.erase_cell(current_position + block)
		board_layer.set_cell(current_position + block, tile_id, piece_atlas)

func clear_next_tetromino_preview() -> void:
	for i in range (14, 19):
		for j in range (6, 10):
			active_layer.erase_cell(Vector2i(i, j))

func check_rows() -> void:
	var row: int = ROWS
	while row > 0:
		var cells_filled: int = 0
		for i in range (COLS):
			if not is_within_bounds(Vector2i(i + 1, row)):
				cells_filled += 1
		if cells_filled == COLS:
			shift_rows(row)
			score += CLEAR_REWARD
			$GameHUD/ScoreLabel.text = "Score: " + str(score)
		else:
			row -= 1

func shift_rows(row) -> void:
	var atlas : Vector2i
	for i in range(row, 1, -1):
		for j in range(COLS):
			atlas = board_layer.get_cell_atlas_coords(Vector2i(j + 1, i - 1))
			if (atlas == Vector2i(-1, -1)):
				board_layer.erase_cell(Vector2i(j + 1, i))
			else:
				board_layer.set_cell(Vector2i(j + 1, i), tile_id, atlas)

#part 4
func clear_board() -> void:
	for i in range (ROWS):
		for j in range(COLS):
			board_layer.erase_cell(Vector2i(j + 1, i + 1))

func is_game_over() -> void:
	for block in active_tetromino:
		if not is_within_bounds(block + current_position):
			land_tetromino()
			$GameHUD/GameOverLabel.visible = true
			$GameHUD/StartGameButton.visible = true
			$GameHUD/StartGameButton.pressed.connect(start_new_game)
			is_game_running = false
