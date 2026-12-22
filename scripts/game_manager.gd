extends Node

var SCORE=0

@onready var score_label: Label = $ScoreLabel


func add_point():
	SCORE+=1
	#print(SCORE)
	score_label.text = "Final Score: " + str(SCORE)
