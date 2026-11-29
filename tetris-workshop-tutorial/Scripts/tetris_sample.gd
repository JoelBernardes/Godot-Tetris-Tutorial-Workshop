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
	pass

func start_new_game() -> void:
	pass

func choose_tetromino() -> Array:
	return []

func initialize_tetromino() -> void:
	pass

func render_tetromino(tetromino: Array, position: Vector2i, atlas: Vector2i) -> void:
	pass

#part 2
func _physics_process(delta: float) -> void:
	pass

func move_tetromino(direction: Vector2i) -> void:
	pass

func is_valid_move(new_poition: Vector2i) -> bool:
	return false

func is_within_bounds(pos: Vector2i) -> bool:
	return false

func clear_tetromino() -> void:
	pass

func rotate_tetromino() -> void:
	pass

func is_valid_rotation() -> bool:
	return false

#part 3
func land_tetromino() -> void:
	pass

func clear_next_tetromino_preview() -> void:
	pass

func check_rows() -> void:
	pass

func shift_rows(row) -> void:
	pass

#part 4
func clear_board() -> void:
	pass

func is_game_over() -> void:
	pass
