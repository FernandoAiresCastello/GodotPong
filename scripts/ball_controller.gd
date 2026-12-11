extends Sprite2D

@export var speed: float = 5

var moveVector = Vector2(speed, -speed)

func _ready():
	pass

func _process(delta):
	
	# move
	transform = transform.translated(moveVector)

	var ball_rect = global_transform * get_rect()
	
	# check top/bottom wall collision
	var top_wall = $"../top_wall".global_transform * $"../top_wall".get_rect()
	var bottom_wall = $"../bottom_wall".global_transform * $"../bottom_wall".get_rect()
	if ball_rect.intersects(top_wall) || ball_rect.intersects(bottom_wall):
		moveVector.y = -moveVector.y
		$"../wall_bounce_sound".play()

	# check left/right paddle collision
	var left_bat = $"../left_bat".global_transform * $"../left_bat".get_rect()
	var right_bat = $"../right_bat".global_transform * $"../right_bat".get_rect()
	if ball_rect.intersects(left_bat) || ball_rect.intersects(right_bat):
		moveVector.x = -moveVector.x
		$"../bat_bounce_sound".play()

	# check scoring
	var right_wall = $"../right_wall".global_transform * $"../right_wall".get_rect()
	if ball_rect.intersects(right_wall):
		Globals.left_score += 1
		$"../left_score_label".text = str(Globals.left_score)
		position = Vector2(0, 0)
	var left_wall = $"../left_wall".global_transform * $"../left_wall".get_rect()
	if ball_rect.intersects(left_wall):
		Globals.right_score += 1
		$"../right_score_label".text = str(Globals.right_score)
		position = Vector2(0, 0)
