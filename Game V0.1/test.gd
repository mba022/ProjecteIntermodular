extends Node2D

#Variables of tHe script, all of em (not optimized)
var distance
var end_point
var color

var _mouse_position = null
var _is_mouse_down := false
@onready var _ball = $Ball
#movement settings, this make the ball updates its path and gets the cursor an use 
#applying the bounce and how much of it.
func _ready():
	_ball.apply_central_impulse(Vector2(1000, 1000))


func _process(_delta):
	pass
func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.is_pressed():
				_is_mouse_down = true
		else:
				_is_mouse_down = false
				_mouse_released()



	if event is InputEventMouseMotion and _is_mouse_down:
		_mouse_position = get_local_mouse_position()
	else:
		_mouse_position = null

		queue_redraw()
#The line that shows how much force is applyed to the ball.
func _draw():
	if _mouse_position != null:
		var end_point = _mouse_position
		var distance = _ball.position.distance_to(end_point)
		
		if distance > 100:
			var direction = (end_point - _ball.position).normalized()
			end_point = _ball.position + direction * 100

#Here to change the color depending on the distance betwen the ball and teh mouse.
	if distance < 25:
		color = Color.YELLOW
	elif distance < 50:
		color = Color.CORAL
	elif distance < 75:
		color = Color.ORANGE
	else:
		color = Color.RED

	draw_line(_ball.position, end_point, Color.YELLOW, 6)

#Ball movement (easy mode)
func _mouse_released():
	if _mouse_position != null:
		_ball.apply_impulse(Vector2(200, 200))
		
