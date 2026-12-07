extends StaticBody2D
class_name ColoredWall

@export var wallColor : ColorComponent.COLOR = ColorComponent.COLOR.BLUE
@onready var color_component: ColorComponent = $ColorComponent

func _ready() -> void:
	color_component.setCurrentColor(wallColor)
	toggleWallColor(wallColor)
func toggleWallColor(newColor : ColorComponent.COLOR) -> void:
	match newColor:
		ColorComponent.COLOR.PINK:
			set_collision_layer_value(2,true)
			set_collision_layer_value(3,false)
		ColorComponent.COLOR.BLUE:
			set_collision_layer_value(2,false)
			set_collision_layer_value(3,true)
func getColorComponent() -> ColorComponent:
	return color_component
