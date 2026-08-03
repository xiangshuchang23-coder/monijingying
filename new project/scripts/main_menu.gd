extends Control

# 主菜单

func _ready():
	# 检查是否有存档
	var has_save = FileAccess.file_exists("user://save_game.json")
	$VBox/LoadGameButton.disabled = not has_save

func _on_new_game_pressed():
	# 开始新游戏
	get_tree().change_scene_to_file("res://scenes/main.tscn")

func _on_load_game_pressed():
	# 加载游戏 - 先切换场景，再加载存档
	get_tree().change_scene_to_file("res://scenes/main.tscn")
	# 延迟加载存档，等待场景加载完成
	await get_tree().create_timer(0.5).timeout
	var save_system = get_node_or_null("/root/Main/SaveSystem")
	if save_system:
		save_system.load_game()

func _on_settings_pressed():
	# 打开设置界面（待实现）
	pass

func _on_quit_pressed():
	# 退出游戏
	get_tree().quit()
