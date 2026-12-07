extends Control
class_name MainMenu

@export var initialControl : Control
var currentControl : Control
signal levelSelected(levelToLoad : int)
var levels : Dictionary[int, int] = {
	0 : 0,
	1 : 0,
	2 : 2,
	3 : 0,
	4 : 0,
	5 : 4,
	6 : 0,
	7 : 0
}
var buttonScene : PackedScene = preload("res://Scenes/UI/levelButton.tscn")
@onready var level_select_panel: FlowContainer = $VBoxContainer/mainPanel/levelSelectPanel


func setUpLevels(data : SaveData) -> void:
	var clearedLevelThemes : Array[StyleBoxFlat] = [load("res://Resources/ButtonStyles/Cleared/normal.tres"),load("res://Resources/ButtonStyles/Cleared/hoverPressed.tres")]
	var unlockedLevelThemes : Array[StyleBoxFlat] =  [load("res://Resources/ButtonStyles/Unlocked/normal.tres"),load("res://Resources/ButtonStyles/Unlocked/hoverPressed.tres")]
	var curr : int = 0
	for key in levels.keys():
		var btn : LevelButton = buttonScene.instantiate()
		level_select_panel.add_child(btn)
		btn.ID = key
		btn.pressedID.connect(levelButtonPressed)
		btn.mouse_entered.connect(_on_lvl_select_focus_entered)
		btn.disabled = true
		btn.mouse_filter = Control.MOUSE_FILTER_IGNORE
		btn.id.text = str(btn.ID)
		if data.levelData[key][0] > 0:
			btn.require.text = str(data.levelData[key][0])
			btn.require_box.visible = true
			if data.coins >= data.levelData[key][0]:
				btn.disabled = false
				btn.mouse_filter = Control.MOUSE_FILTER_PASS
				btn.add_theme_stylebox_override("normal", unlockedLevelThemes[0])
				btn.add_theme_stylebox_override("pressed", unlockedLevelThemes[1])
				btn.add_theme_stylebox_override("hover", unlockedLevelThemes[1])
		elif curr <= data.storyLevel:
			btn.disabled = false
			btn.mouse_filter = Control.MOUSE_FILTER_PASS
			curr += 1
			btn.add_theme_stylebox_override("normal", unlockedLevelThemes[0])
			btn.add_theme_stylebox_override("pressed", unlockedLevelThemes[1])
			btn.add_theme_stylebox_override("hover", unlockedLevelThemes[1])
		if data.levelData[key][1] == true:
			btn.remove_theme_stylebox_override("normal")
			btn.remove_theme_stylebox_override("hover")
			btn.remove_theme_stylebox_override("pressed")
			btn.add_theme_stylebox_override("normal", clearedLevelThemes[0])
			btn.add_theme_stylebox_override("pressed", clearedLevelThemes[1])
			btn.add_theme_stylebox_override("hover", clearedLevelThemes[1])
			if data.levelData[key][2] == true:
				btn.id.set("theme_override_colors/font_color", Color.GOLD)
func levelButtonPressed(id : int) -> void:
	$levelSelected.play()
	levelSelected.emit(id)

func changeControl(newControl : Control) -> void:
	if currentControl:
		currentControl.visible = false
	currentControl = newControl
	currentControl.visible = true
	
func enable(data : SaveData) -> void:
	for rect : TextureRect in $stars.get_children():
		rect.visible = false
	for i in range(data.getCompletionTier()):
		var rect : TextureRect = $stars.get_child(i)
		rect.visible = true
	changeControl($VBoxContainer/mainPanel/buttons)
	$VBoxContainer/mainPanel/buttonContainer.visible = false
	for child in level_select_panel.get_children():
		child.queue_free()
	setUpLevels(data)
	self.visible = true
func disable() -> void:
	self.visible = false

func _on_lvl_select_pressed() -> void:
	$buttonPressed.play()
	changeControl($VBoxContainer/mainPanel/levelSelectPanel)
	$VBoxContainer/mainPanel/buttonContainer.visible = true
func _on_credits_pressed() -> void:
	$buttonPressed.play()
	changeControl($VBoxContainer/mainPanel/credits)
	$VBoxContainer/mainPanel/buttonContainer.visible = true

func _on_back_pressed() -> void:
	$buttonPressed.play()
	changeControl($VBoxContainer/mainPanel/buttons)
	$VBoxContainer/mainPanel/buttonContainer.visible = false
func _on_lvl_select_focus_entered() -> void:
	$buttonHover.play()
