extends CanvasLayer

# 暂停菜单

var is_paused = false

@onready var menu_panel = $MenuPanel
@onready var background = $Background

func _ready():
	# 隐藏菜单
	menu_panel.visible = false
	background.visible = false
	# 设置层级，确保在最上层
	layer = 100
	# 设置处理模式，即使暂停也能接收输入
	process_mode = Node.PROCESS_MODE_ALWAYS

func _input(event):
	if event.is_action_pressed("ui_cancel"):
		toggle_pause()
		get_viewport().set_input_as_handled()

func toggle_pause():
	is_paused = !is_paused
	menu_panel.visible = is_paused
	background.visible = is_paused
	get_tree().paused = is_paused

func _on_resume_button_pressed():
	toggle_pause()

func _on_settings_button_pressed():
	# TODO: 打开设置界面
	pass

func _on_main_menu_button_pressed():
	# 返回主菜单
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")

func _on_quit_button_pressed():
	# 退出游戏
	get_tree().quit()
