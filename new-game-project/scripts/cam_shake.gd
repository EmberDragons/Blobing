extends Camera2D


@export var randomStrength: float = 10.0
@export var shakeFade: float = 5.0

var rng = RandomNumberGenerator.new()
var shake_strength : float = 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	update_shake(delta)

func apply_shake(str):
	shake_strength+=randomStrength*str;


func random_offset() -> Vector2:
	return Vector2(rng.randf_range(-shake_strength, shake_strength), rng.randf_range(-shake_strength,shake_strength))
	

func update_shake(delta):
	if shake_strength>0:
		shake_strength = lerpf(shake_strength,0,shakeFade*delta)
		offset = random_offset()
