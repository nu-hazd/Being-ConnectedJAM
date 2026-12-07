extends Area2D
class_name ColorComponent

static var colors : Array[Color] = [Color("bb1d5b"), Color("242490")]
@export var spriteToModulate : Sprite2D
signal colorChanged(newColor : COLOR)


enum COLOR {
	PINK,
	BLUE
}

var currentColor : COLOR = COLOR.BLUE

func getCurrentColor() -> COLOR:
	return currentColor
func setCurrentColor(new : COLOR) -> void:
	var prev : COLOR = currentColor
	currentColor = new
	changeSpriteColor(currentColor)
	if prev != currentColor:
		$changeColor.play()
		colorChanged.emit(currentColor)
		
func toggleColor() -> void:
	if currentColor == COLOR.BLUE:
		setCurrentColor(COLOR.PINK)
	else:
		setCurrentColor(COLOR.BLUE)
func changeSpriteColor(newColor : ColorComponent.COLOR) -> void:
	match newColor:
		ColorComponent.COLOR.PINK:
			spriteToModulate.modulate = Color("bb1d5b")
		ColorComponent.COLOR.BLUE:
			spriteToModulate.modulate = Color("242490")

func isSameColor(otherColorComponent : ColorComponent) -> bool:
	return otherColorComponent.getCurrentColor() == self.getCurrentColor()
func isOpositeColor(otherColorComponent : ColorComponent) -> bool:
	return not isSameColor(otherColorComponent)
