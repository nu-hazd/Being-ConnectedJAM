extends Area2D
class_name RectangularArea
@onready var color_component: ColorComponent = $ColorComponent
@export var strength : float = 128
@export var initialColor : ColorComponent.COLOR = ColorComponent.COLOR.PINK
var playerBall : PlayerBall

func _ready() -> void:
	color_component.setCurrentColor(initialColor)
	set_physics_process(false)
func _physics_process(_delta: float) -> void:
	if playerBall:
		if playerBall.getColorComponent().isSameColor(color_component):
			playerBall.apply_central_force(-Vector2(cos(rotation),sin(rotation)).normalized() * strength)
		else:
			playerBall.apply_central_force(Vector2(cos(rotation),sin(rotation)).normalized() * strength)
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
