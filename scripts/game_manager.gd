extends Node

var SCORE=0

@onready var score_label: Label = $"../HUD/CoinLabel"
@onready var total_coins: int = $"../Coins".get_child_count()

func _ready() -> void:
	update_score()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("restart") and not event.is_echo():
		Engine.time_scale = 1.0
		get_tree().reload_current_scene()


func add_point():
	SCORE+=1
	update_score()

func update_score() -> void:
	score_label.text = "Coins: %d/%d" % [SCORE, total_coins]
