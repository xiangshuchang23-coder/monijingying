extends Node

# 存档系统 - 使用 GameData autoload
var save_path = "user://save_game.json"

signal game_saved()
signal game_loaded()

func save_game():
	var save_data = GameData.save_data()

	# 添加农场数据
	var planting_system = get_node_or_null("/root/Main/PlantingSystem")
	if planting_system:
		save_data["farm"] = planting_system.save_data()

	# 添加NPC数据
	var npc_data = {}
	var npc_nodes = get_tree().get_nodes_in_group("npc")
	for npc in npc_nodes:
		if npc.has_method("save_data"):
			npc_data[npc.npc_name] = npc.save_data()
	save_data["npc"] = npc_data

	var file = FileAccess.open(save_path, FileAccess.WRITE)
	if file:
		file.store_string(JSON.stringify(save_data, "\t"))
		file.close()
		emit_signal("game_saved")
		print("游戏已保存")

func load_game() -> bool:
	if not FileAccess.file_exists(save_path):
		print("存档文件不存在")
		return false

	var file = FileAccess.open(save_path, FileAccess.READ)
	if not file:
		print("无法打开存档文件")
		return false

	var json_string = file.get_as_text()
	file.close()

	var json = JSON.new()
	var error = json.parse(json_string)
	if error != OK:
		print("解析存档文件失败")
		return false

	var save_data = json.data

	# 加载基础数据
	GameData.load_data(save_data)

	# 加载农场数据
	if "farm" in save_data:
		var planting_system = get_node_or_null("/root/Main/PlantingSystem")
		if planting_system:
			planting_system.load_data(save_data["farm"])

	# 加载NPC数据
	if "npc" in save_data:
		var npc_nodes = get_tree().get_nodes_in_group("npc")
		for npc in npc_nodes:
			if npc.has_method("load_data") and npc.npc_name in save_data["npc"]:
				npc.load_data(save_data["npc"][npc.npc_name])

	emit_signal("game_loaded")
	print("游戏已加载")
	return true

func delete_save():
	if FileAccess.file_exists(save_path):
		DirAccess.remove_absolute(save_path)
		print("存档已删除")

func has_save() -> bool:
	return FileAccess.file_exists(save_path)
