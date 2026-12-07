extends Node
class_name PuzzleGameMain

const savePath : String = "res://Resources/save.tres"
var data : SaveData
@onready var main_menu: MainMenu = $UI/MainMenu
@onready var level_result: Control = $UI/LevelResult
@onready var _2d: Node2D = $"2D"

func _ready() -> void:
	loadData()
	main_menu.enable(data)
	main_menu.levelSelected.connect(enterLevel)
	saveData()
func loadData() -> void:
	if ResourceLoader.exists(savePath):
		data = ResourceLoader.load(savePath)
	else:
		data = SaveData.new()
func saveData() -> void:
	if ResourceSaver.save(data, savePath) != OK:
		push_error("Save failed.")

var levelPath : String = "res://Scenes/Levels/"
func enterLevel(id : int) -> void:
	$UI/blackScreen/fade.play("fade")
	await $UI/blackScreen/fade.animation_finished
	var packedScene : PackedScene
	if ResourceLoader.exists(levelPath+str(id)+".tscn"):
		packedScene= ResourceLoader.load(levelPath+str(id)+".tscn") as PackedScene
	var levelToEnter : Level = packedScene.instantiate()
	levelToEnter.levelOver.connect(levelOver)
	levelToEnter.enterLevel(data.levelData[levelToEnter.id])
	main_menu.visible = false
	_2d.add_child(levelToEnter)
	$UI/blackScreen/fade.play_backwards("fade")
	
func levelOver(levelId : int, cleared : bool, coinCollected : bool):
	if cleared:
		$UI/LevelResult/win.play()
		if data.levelData[levelId][1] == false:
			data.levelData[levelId][1] = true
			if data.levelData[levelId][0] == 0:
				data.storyLevel += 1
		if data.levelData[levelId][2] == false and coinCollected:
			data.levelData[levelId][2] = true
			data.coins += 1
		
		$UI/LevelResult/other/cleared.visible = true
		$UI/LevelResult/other/failed.visible = false
		if coinCollected:
			$UI/LevelResult/other/cleared.set( "theme_override_colors/font_color",Color("eac100"))
		else:
			$UI/LevelResult/other/cleared.set( "theme_override_colors/font_color",Color("00ff00"))
	else:
		$UI/LevelResult/lose.play()
		$UI/LevelResult/other/cleared.visible = false
		$UI/LevelResult/other/failed.visible = true
	saveData()
	$UI/LevelResult/levelOver.play("showScreen")

func exitLevel() -> void:
	$UI/blackScreen/fade.play("fade")
	await $UI/blackScreen/fade.animation_finished
	$UI/LevelResult/screenAnim.play("RESET")
	$UI/LevelResult/levelOver.play("RESET")
	var lvToExit : Level = _2d.get_child(0)
	if lvToExit:
		_2d.remove_child(lvToExit)
		lvToExit.queue_free()
		main_menu.enable(data)
	$UI/blackScreen/fade.play_backwards("fade")


func _on_retry_pressed() -> void:
	$UI/MainMenu/buttonPressed.play()
	var lvlNum : int = (_2d.get_child(0) as Level).id
	exitLevel()
	enterLevel(lvlNum)
func _on_exit_pressed() -> void:
	$UI/MainMenu/buttonPressed.play()
	exitLevel()

func _on_retry_mouse_entered() -> void:
	$UI/MainMenu/buttonHover.play()
