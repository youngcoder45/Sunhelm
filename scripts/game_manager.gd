extends Node

var SCORE=0

@onready var score_label: Label = $"../HUD/CoinLabel"
@onready var total_coins: int = $"../Coins".get_child_count()
@onready var completion_panel: PanelContainer = $"../HUD/CompletionPanel"
@onready var result_label: Label = $"../HUD/CompletionPanel/Contents/ResultLabel"
@onready var restart_button: Button = $"../HUD/CompletionPanel/Contents/RestartButton"
var completed := false

func _ready() -> void:
	$"../HUD".show()
	update_score()
	restart_button.pressed.connect(restart_level)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("restart") and not event.is_echo():
		restart_level()

func restart_level() -> void:
	Engine.time_scale = 1.0
	get_tree().reload_current_scene()

func complete_level() -> void:
	if completed:
		return
	completed = true
	result_label.text = "Level complete! Coins: %d/%d" % [SCORE, total_coins]
	completion_panel.show()
	Engine.time_scale = 0.0


func add_point():
	SCORE+=1
	update_score()

func update_score() -> void:
	score_label.text = "Coins: %d/%d" % [SCORE, total_coins]
