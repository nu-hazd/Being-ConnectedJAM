extends Button
class_name LevelButton

var ID : int
signal pressedID(id : int)

@onready var require_box: HBoxContainer = $require
@onready var require: Label = $require/require
@onready var id: Label = $id

func _on_pressed() -> void:
	pressedID.emit(ID)


	
