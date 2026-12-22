extends Area2D

@onready var timer: Timer = $Timer
var triggered := false


func _on_body_entered(body: Node2D) -> void:
	if triggered or not (body is CharacterBody2D):
		return
	triggered = true
	set_deferred("monitoring", false)
	Engine.time_scale = 0.5
	var collision_shape := body.get_node_or_null("CollisionShape2D") as CollisionShape2D
	if collision_shape:
		collision_shape.set_deferred("disabled", true)
	timer.start()


func _on_timer_timeout() -> void:
	Engine.time_scale=1
	get_tree().reload_current_scene()
