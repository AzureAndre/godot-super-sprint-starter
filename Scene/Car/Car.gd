extends Area2D

@export var max_speed:float = 380.0
@export var  acceleration: float = 100.0 
@export var  friction: float = 150.0

var _throttle: float = 0.0
var _velocity: float = 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _process(delta: float) -> void:
		_throttle = Input.get_action_strength("ui_up")

func _physics_process(delta: float) -> void:
	apply_throttle(delta)
	position += transform.x * _velocity * delta

func apply_throttle(delta: float) -> void:
	if _throttle > 0.0:
		_velocity += acceleration * delta
	else:
		_velocity -= friction * delta
	_velocity = clampf(_velocity,0.0, max_speed)
