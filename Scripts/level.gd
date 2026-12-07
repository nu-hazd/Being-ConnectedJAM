extends Node2D
class_name Level

@export var id : int = 0
@export var levelGravity : Vector2  = Vector2.ZERO

@onready var spikes: Node2D = $spikes
@onready var initialLaunchPad: LaunchPad = $launchPads/initialLaunchPad
@onready var coin: Area2D = $coin
@onready var player_ball: PlayerBall = $playerBall
var hasLaunched : bool = false

var previouslyCollectedCoin : bool = false
var collectedCoin : bool = false
signal levelOver(id : int, cleared : bool, coinCollected : bool )
func _ready() -> void:
	if previouslyCollectedCoin:
		$coin/inner.modulate = Color("4a3d00ff")
	if levelGravity == Vector2.ZERO:
		$gravityIndicator.visible = false
	initialLaunchPad.firstLaunch.connect(playerLaunched)
	for spike : Spikes in spikes.get_children():
		spike.playerInSpikes.connect(loseLevel)
func enterLevel(data : Array) -> void:
	previouslyCollectedCoin = data[2]
func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("loseLevel"):
		loseLevel()
	if hasLaunched:
		player_ball.apply_central_force(levelGravity*delta)
	if player_ball.linear_velocity == Vector2.ZERO and hasLaunched and not player_ball.currentlyDocked:
		loseLevel()
func playerLaunched() -> void:
	hasLaunched = true

func winLevel() -> void:
	set_physics_process(false)
	player_ball.win()
	levelOver.emit(id, true, collectedCoin)
func loseLevel() -> void:
	set_physics_process(false)
	player_ball.lose()
	levelOver.emit(id, false, false)
func _on_coin_body_entered(body: Node2D) -> void:
	if body is PlayerBall:
		collectedCoin = true
		$collectCoin.play()
		coin.queue_free()


func _on_win_body_entered(body: Node2D) -> void:
	if body is PlayerBall:
		winLevel()
