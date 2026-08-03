extends Area2D

# 出口区域
@export var target_scene = "town"
var player_nearby = false

signal exit_triggered(target_scene)

func _ready():
	connect("body_entered", _on_body_entered)
	connect("body_exited", _on_body_exited)

func _on_body_entered(body):
	# 检测玩家（通过脚本类型或名称）
	if body is CharacterBody2D or body.name == "Player":
		player_nearby = true

func _on_body_exited(body):
	if body is CharacterBody2D or body.name == "Player":
		player_nearby = false

func _input_event(_viewport, event, _shape_idx):
	if event.is_action_pressed("interact") and player_nearby:
		trigger_exit()

func trigger_exit():
	# 保存玩家位置到 GameData
	var player = get_tree().get_first_node_in_group("player")
	if player:
		GameData.player_position = player.position

	# 尝试通过 SceneTransition 切换场景
	var scene_transition = get_node_or_null("/root/Main/SceneTransition")
	if scene_transition:
		scene_transition.change_scene(target_scene)
	else:
		# 直接切换场景（当 SceneTransition 不存在时）
		match target_scene:
			"town":
				get_tree().change_scene_to_file("res://scenes/main.tscn")
			"farm":
				get_tree().change_scene_to_file("res://scenes/farm.tscn")
			_:
				get_tree().change_scene_to_file("res://scenes/main.tscn")

	emit_signal("exit_triggered", target_scene)
