extends Area2D
class_name LaunchPad

var playerInDockRange : bool = false
var player : PlayerBall
var playerDocked : bool = false
var playerLaunched : bool = false
signal firstLaunch
@export var launchForce : int = 500
@onready var color_component: ColorComponent = $ColorComponent
@export var startColor : ColorComponent.COLOR = ColorComponent.COLOR.PINK
func _ready() -> void:
	color_component.currentColor = startColor
	color_component.changeSpriteColor(startColor)
func _physics_process(_delta: float) -> void:
	if player:
		if not playerDocked and not playerLaunched and player.getColorComponent().isSameColor(color_component) and playerInDockRange:
			dockPlayer()
		if playerDocked and player.color_component.isOpositeColor(color_component):
			player.apply_central_impulse((global_position - get_global_mouse_position()).normalized()*launchForce)
			player.currentlyDocked = false
			$launch.play()
			firstLaunch.emit()
			playerDocked = false
			playerLaunched = true
		if playerDocked:
			$Line2D.visible = true
			$Line2D.points[1] = get_global_mouse_position().direction_to(global_position).normalized()*64
		else:
			$Line2D.visible = false
func _on_body_entered(body: Node2D) -> void:
	if body is PlayerBall:
		player = body
func _on_body_exited(body: Node2D) -> void:
	if body is PlayerBall:
		playerLaunched = false
		body = null
func dockPlayer() -> void:
	$dock.play()
	player.currentlyDocked = true
	player.gravity_scale = 0
	playerDocked = true
	player.global_position = self.global_position
	player.linear_velocity = Vector2.ZERO

func getColorComponent() -> ColorComponent:
	return color_component
func _on_dock_range_body_entered(body: Node2D) -> void:
	if body is PlayerBall:
		playerInDockRange = true
func _on_dock_range_body_exited(body: Node2D) -> void:
	if body is PlayerBall:
		playerInDockRange = false
