extends Area2D

@export var max_speed:float = 380.0
@export var  acceleration: float = 100.0 
@export var  friction: float = 150.0
@export var steer_strength: float = 8.0
@export var min_steer_factor: float = 1

var _throttle: float = 0.0
var _velocity: float = 0.0
var _steer: float = 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _process(delta: float) -> void:
		_throttle = Input.get_action_strength("ui_up")
		_steer = Input.get_axis("ui_left", "ui_right")

func _physics_process(delta: float) -> void:
	apply_throttle(delta)
	apply_rotation(delta)
	position += transform.x * _velocity * delta

func apply_throttle(delta: float) -> void:
	if _throttle > 0.0:
		_velocity += acceleration * delta
	else:
		_velocity -= friction * delta
	_velocity = clampf(_velocity,0.0, max_speed)

func apply_rotation(delta: float) -> void:
	rotate(get_steer_factor() * delta * _steer)

func get_steer_factor() -> float:
	#return steer_strength
	return clampf(1-(_velocity/max_speed), min_steer_factor, steer_strength)
	#return clampf(1-pow(_velocity/max_speed),2.0), min_steer_factor, steer_strength)
