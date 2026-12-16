extends Node

var score = 0 #NEW
var game_over = false #NEW
var can_restart = false #NEW

@onready var player = $Bird
@onready var score_label = $UI/ScoreLabel #NEW
@onready var message_label = $UI/MessageLabel #NEW

func _ready() -> void: #NEW
	player.died.connect(_on_player_died)
	#whenever the player emits "died", run the function at the bottom of this script

func _process(_delta: float) -> void:

	#hide the "press space" message as soon as santa takes off (NEW)
	if player.started and not game_over:
		message_label.hide()

	if can_restart and Input.is_action_just_pressed("Jump"):
		get_tree().reload_current_scene()

func _on_scored() -> void: #NEW
	score += 1
	score_label.text = str(score)

func _on_player_died() -> void: #NEW
	game_over = true
	message_label.text = "Game over :(\nPress space to try again!"
	message_label.show()
	await get_tree().create_timer(0.5).timeout
	#"await" pauses this function for half a second so you can't instantly restart
	#by accident while you're still spamming the jump button
	can_restart = true
