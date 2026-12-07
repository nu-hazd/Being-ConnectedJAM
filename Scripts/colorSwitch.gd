extends StaticBody2D
class_name ColorSwitch
@export var objectToAlter : Node2D
var colorComponent : ColorComponent
var cd : bool = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if not objectToAlter.has_method("getColorComponent"):
		push_error("Invalid object set.")
		queue_free()
	$anims.play("standby")
	$Line2D.points[1] = Vector2(to_local(objectToAlter.global_position))
	colorComponent = objectToAlter.getColorComponent()


func _on_contact_area_body_entered(body: Node2D) -> void:
	if body is PlayerBall:
		fire()

func fire() -> void:
	if not cd:
		colorComponent.toggleColor()
		$anims.play("toggle")
		await $anims.animation_finished
		cd = false
