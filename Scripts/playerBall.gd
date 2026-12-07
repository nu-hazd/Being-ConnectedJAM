extends RigidBody2D
class_name PlayerBall

@onready var color_component: ColorComponent = $ColorComponent
@onready var sprite_2d: Sprite2D = $Sprite2D
@export var startColor : ColorComponent.COLOR = ColorComponent.COLOR.PINK
@onready var recharge: ProgressBar = $recharge
var currentlyDocked : bool = false
func _ready() -> void:
	color_component.currentColor = startColor
	color_component.changeSpriteColor(startColor)
	recharge.value = 0
func _physics_process(delta: float) -> void:
	updateLines()
	recharge.value = max(0, recharge.value-delta)
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("toggleColor") and recharge.value == 0:
		color_component.toggleColor()
		recharge.value = 1
func colorChanged(_newColor : ColorComponent.COLOR) -> void:
	set_collision_mask_value(2, false)
	set_collision_mask_value(3, false)
	if _newColor == ColorComponent.COLOR.PINK:
		set_collision_mask_value(2, true)
	else:
		set_collision_mask_value(3, true)

func getColorComponent() -> ColorComponent:
	return color_component
var componentsInRange : Array[ColorComponent] = []
@onready var lines: Node2D = $lines

func lose() -> void:
	set_physics_process(false)
	$anims.play("lose")
func win() -> void:
	set_physics_process(false)
	$anims.play("win")
func _on_color_component_area_entered(area: Area2D) -> void:
	if area is ColorComponent:
		componentsInRange.push_back(area)
		var lineToAdd = Line2D.new()
		lineToAdd.width = 5
		lines.add_child(lineToAdd)
func _on_color_component_area_exited(area: Area2D) -> void:
	if area is ColorComponent:
		var index : int = componentsInRange.find(area)
		var toRemove : Line2D = lines.get_child(index)
		lines.remove_child(toRemove)
		toRemove.queue_free()
		componentsInRange.erase(area)

func updateLines() -> void:
	for i in range(componentsInRange.size()):
		var line : Line2D = lines.get_child(i)
		var component : ColorComponent = componentsInRange[i]
		line.points = [to_local(global_position), to_local(component.global_position)]
		if component.isSameColor(color_component):
			line.default_color = ColorComponent.colors[color_component.getCurrentColor() as int]
			line.visible = true
		else:
			line.visible = false

func _on_sound_playdetect_body_entered(body: Node2D) -> void:
	$bounce.play()
