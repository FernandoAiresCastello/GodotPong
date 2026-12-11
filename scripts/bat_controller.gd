extends Sprite2D

@export var speed: float = 5
@export var upKey: Key
@export var downKey: Key

func _ready():
	pass

func _process(delta):
	
	if Input.is_key_pressed(downKey):
		transform = transform.translated(Vector2(0.0, speed))
	elif Input.is_key_pressed(upKey):
		transform = transform.translated(Vector2(0.0, -speed))
	
	pass
