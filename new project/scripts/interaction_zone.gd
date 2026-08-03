extends Area2D

@export var interaction_text = "按E互动"
@export var building_name = "建筑"

var player_nearby = false

signal player_entered(building_name)
signal player_exited(building_name)
signal interaction_triggered(building_name)

func _on_body_entered(body):
	if body.is_in_group("player"):
		player_nearby = true
		emit_signal("player_entered", building_name)

func _on_body_exited(body):
	if body.is_in_group("player"):
		player_nearby = false
		emit_signal("player_exited", building_name)

func _input(event):
	if player_nearby and event.is_action_pressed("interact"):
		emit_signal("interaction_triggered", building_name)
