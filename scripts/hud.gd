@tool
extends CanvasLayer

func _enter_tree() -> void:
	visible = not Engine.is_editor_hint()
