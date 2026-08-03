extends Area2D

# 出口区域

@export var target_scene = "town"
@export var exit_text = "按 E 返回城镇"
var player_nearby = false
var prompt_label: Label

signal exit_triggered(target_scene)

func _ready():
	# 创建提示标签
	prompt_label = Label.new()
	prompt_label.text = exit_text
	prompt_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	prompt_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	prompt_label.position = Vector2(-80, -50)
	prompt_label.size = Vector2(160, 30)

	# 设置标签样式
	prompt_label.add_theme_color_override("font_color", Color.WHITE)
	prompt_label.add_theme_color_override("font_shadow_color", Color.BLACK)
	prompt_label.add_theme_constant_override("shadow_offset_x", 2)
	prompt_label.add_theme_constant_override("shadow_offset_y", 2)
	prompt_label.visible = false
	add_child(prompt_label)

	connect("body_entered", _on_body_entered)
	connect("body_exited", _on_body_exited)

func _on_body_entered(body):
	# 检测玩家（通过脚本类型或名称）
	if body is CharacterBody2D or body.name == "Player":
		player_nearby = true
		prompt_label.visible = true
		# 添加闪烁效果
		_blink_prompt()

func _on_body_exited(body):
	if body is CharacterBody2D or body.name == "Player":
		player_nearby = false
		prompt_label.visible = false

func _input_event(_viewport, event, _shape_idx):
	if event.is_action_pressed("interact") and player_nearby:
		trigger_exit()

func _blink_prompt():
	# 闪烁提示效果
	var tween = create_tween()
	tween.set_loops(3)
	tween.tween_property(prompt_label, "modulate:a", 0.3, 0.3)
	tween.tween_property(prompt_label, "modulate:a", 1.0, 0.3)

func trigger_exit():
	# 保存玩家位置到 GameData
	var player = get_tree().get_first_node_in_group("player")
	if player:
		GameData.player_position = player.position

	# 尝试通过 SceneTransition 切换场景
	var scene_transition = get_node_or_null("/root/Main/SceneTransition")
	if scene_transition and scene_transition.has_method("change_scene"):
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
