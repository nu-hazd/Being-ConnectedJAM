extends Area2D
class_name CircularArea
@onready var color_component: ColorComponent = $ColorComponent
@export var strength : float = 128
@export var initialColor : ColorComponent.COLOR = ColorComponent.COLOR.PINK
var playerBall : PlayerBall

func _ready() -> void:
	color_component.setCurrentColor(initialColor)
	set_physics_process(false)
func _physics_process(_delta: float) -> void:
	if playerBall:
		var to_ball : Vector2 = global_position.direction_to(playerBall.global_position).normalized()
		if playerBall.getColorComponent().isSameColor(color_component):
			playerBall.apply_central_force(-to_ball * strength)
		else:
			playerBall.apply_central_force(to_ball * strength)
func _on_body_entered(body: Node2D) -> void:
	if body is PlayerBall:
		set_physics_process(true)
		playerBall = body
func _on_body_exited(body: Node2D) -> void:
	if body is PlayerBall:
		set_physics_process(false)
		playerBall = null
func getColorComponent() -> ColorComponent:
	return color_component
