extends Node2D
#Variables of tHe script, all of em (not optimized)
var distance
var end_point
var _mouse_position = null
var _is_mouse_down := false
var color = null



@onready var _ball = $Ball


func _ready():
	pass

func _process(_delta):
	pass

func _input(event):

	# Detectar el clic del ratón
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:

			if event.is_pressed():
				_is_mouse_down = true
				_mouse_position = get_global_mouse_position()

			else:
				if _is_mouse_down:

# Calcular la dirección del lanzamiento
					var direction = (_mouse_position - _ball.global_position).normalized()

# Lanzar la pelota
					_ball.apply_central_impulse(direction * 400)
				_is_mouse_down = false
# Actualizar la posición del ratón
	if event is InputEventMouseMotion and _is_mouse_down:
		_mouse_position = get_global_mouse_position()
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
		
