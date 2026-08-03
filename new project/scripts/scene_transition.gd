extends Node

# 场景切换系统 - 使用 GameData autoload

signal scene_changed(new_scene)

func change_scene(new_scene: String):
	if new_scene == GameData.current_scene:
		return

	# 保存当前场景状态
	save_scene_state()

	# 更新 GameData 中的场景
	GameData.change_scene(new_scene)

	# 加载新场景
	match new_scene:
		"town":
			get_tree().change_scene_to_file("res://scenes/town_map.tscn")
		"farm":
			get_tree().change_scene_to_file("res://scenes/farm.tscn")

	emit_signal("scene_changed", new_scene)

func save_scene_state():
	# 保存玩家位置已经在 player.gd 中实时更新到 GameData
	# 其他需要保存的状态可以在这里处理
	pass

func get_current_scene() -> String:
	return GameData.current_scene

func can_change_scene() -> bool:
	return true
