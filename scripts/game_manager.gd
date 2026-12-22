extends Node

var SCORE=0

@onready var score_label: Label = $"../HUD/CoinLabel"
@onready var total_coins: int = $"../Coins".get_child_count()

func _ready() -> void:
	update_score()


func add_point():
	SCORE+=1
	update_score()

func update_score() -> void:
	score_label.text = "Coins: %d/%d" % [SCORE, total_coins]
