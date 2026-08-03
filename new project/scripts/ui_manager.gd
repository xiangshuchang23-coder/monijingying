extends CanvasLayer

# UI管理器 - 使用 GameData autoload

# 系统引用
var dialogue_system
var shop_system

# UI节点引用
@onready var time_label = $InfoPanel/VBox/TimeLabel
@onready var season_label = $InfoPanel/VBox/SeasonLabel
@onready var gold_label = $InfoPanel/VBox/GoldLabel
@onready var energy_label = $InfoPanel/VBox/EnergyLabel

@onready var dialogue_panel = $DialoguePanel
@onready var dialogue_name = $DialoguePanel/VBox/NameLabel
@onready var dialogue_text = $DialoguePanel/VBox/TextLabel
@onready var dialogue_hint = $DialoguePanel/VBox/HintLabel

@onready var shop_panel = $ShopPanel
@onready var shop_item_list = $ShopPanel/VBox/ItemList
@onready var shop_gold_label = $ShopPanel/VBox/GoldLabel

@onready var inventory_panel = $InventoryPanel
@onready var inventory_list = $InventoryPanel/VBox/ItemList
@onready var inventory_gold_label = $InventoryPanel/VBox/GoldLabel

# UI状态
var is_shop_open = false
var is_inventory_open = false

func _ready():
	# 连接 GameData 信号
	GameData.connect("time_changed", _on_time_changed)
	GameData.connect("gold_changed", _on_gold_changed)
	GameData.connect("energy_changed", _on_energy_changed)

	# 延迟获取系统节点（等场景加载完成）
	call_deferred("_init_systems")

	# 更新初始显示
	_update_all_display()

func _init_systems():
	dialogue_system = get_node_or_null("/root/Main/DialogueSystem")
	shop_system = get_node_or_null("/root/Main/ShopSystem")

	if dialogue_system and dialogue_system.has_signal("dialogue_started"):
		dialogue_system.connect("dialogue_started", _on_dialogue_started)
		dialogue_system.connect("dialogue_line", _on_dialogue_line)
		dialogue_system.connect("dialogue_ended", _on_dialogue_ended)

	if shop_system and shop_system.has_signal("shop_opened"):
		shop_system.connect("shop_opened", _on_shop_opened)
		shop_system.connect("shop_closed", _on_shop_closed)
		if shop_system.has_signal("purchase_success"):
			shop_system.connect("purchase_success", _on_purchase_success)

func _input(event):
	if event.is_action_pressed("ui_cancel"):
		if is_shop_open:
			close_shop()
		elif is_inventory_open:
			close_inventory()

	if event.is_action_pressed("inventory"):
		toggle_inventory()

	if event.is_action_pressed("save"):
		save_game()

	if event.is_action_pressed("load"):
		load_game()

# ============ 信号回调 ============

func _on_time_changed(_new_time: float):
	time_label.text = "时间: " + GameData.get_time_string()

func _on_gold_changed(new_amount: int):
	gold_label.text = "金币: " + str(new_amount)

func _on_energy_changed(new_energy: int):
	energy_label.text = "体力: " + str(new_energy) + "/" + str(GameData.max_energy)

# ============ 对话系统 ============

func _on_dialogue_started(npc_name: String):
	dialogue_panel.visible = true
	dialogue_name.text = npc_name
	dialogue_text.text = ""
	dialogue_hint.text = ""

func _on_dialogue_line(_npc_name: String, text: String):
	dialogue_text.text = text
	dialogue_hint.text = "按E继续..."

func _on_dialogue_ended():
	dialogue_panel.visible = false

# ============ 商店系统 ============

func _on_shop_opened():
	shop_panel.visible = true
	is_shop_open = true
	update_shop_display()

func _on_shop_closed():
	shop_panel.visible = false
	is_shop_open = false

func _on_purchase_success(_item_name: String, _price: int):
	update_shop_display()
	update_inventory_display()

func _on_buy_button_pressed():
	if not shop_system:
		return
	var selected = shop_item_list.get_selected_items()
	if selected.size() > 0:
		var item_text = shop_item_list.get_item_text(selected[0])
		var item_name = item_text.split(" - ")[0]
		shop_system.buy_item(item_name)

func _on_close_shop_pressed():
	close_shop()

func close_shop():
	if shop_system:
		shop_system.close_shop()

func update_shop_display():
	if shop_system:
		shop_item_list.clear()
		var items = shop_system.get_shop_items()
		for item_name in items:
			var item = items[item_name]
			shop_item_list.add_item(item_name + " - " + str(item["price"]) + "金币")
		shop_gold_label.text = "金币: " + str(GameData.gold)

# ============ 背包系统 ============

func toggle_inventory():
	if is_inventory_open:
		close_inventory()
	else:
		open_inventory()

func open_inventory():
	inventory_panel.visible = true
	is_inventory_open = true
	update_inventory_display()

func close_inventory():
	inventory_panel.visible = false
	is_inventory_open = false

func _on_close_inventory_pressed():
	close_inventory()

func update_inventory_display():
	inventory_list.clear()
	for item_name in GameData.inventory:
		var quantity = GameData.inventory[item_name]
		inventory_list.add_item(item_name + " x" + str(quantity))
	inventory_gold_label.text = "金币: " + str(GameData.gold)

# ============ 存档系统 ============

func save_game():
	var save_system = get_node_or_null("/root/Main/SaveSystem")
	if save_system:
		save_system.save_game()

func load_game():
	var save_system = get_node_or_null("/root/Main/SaveSystem")
	if save_system:
		save_system.load_game()

# ============ 工具函数 ============

func _update_all_display():
	time_label.text = "时间: " + GameData.get_time_string()
	season_label.text = GameData.get_season_string()
	gold_label.text = "金币: " + str(GameData.gold)
	energy_label.text = "体力: " + str(GameData.current_energy) + "/" + str(GameData.max_energy)
