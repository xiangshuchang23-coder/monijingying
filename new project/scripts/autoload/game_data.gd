extends Node

# 全局游戏数据（Autoload单例）
# 这个节点在场景切换时保持不变

# 游戏状态
var current_time = 6.0
var time_speed = 1.0
var current_season = "春"
var current_day = 1
var current_year = 1

# 金币系统
var gold = 100

# 背包系统
var inventory = {}

# 体力系统
var max_energy = 100
var current_energy = 100

# 玩家位置
var player_position = Vector2(400, 380)

# 当前场景
var current_scene = "town"

# 信号
signal time_changed(new_time)
signal day_changed(new_day)
signal season_changed(new_season)
signal gold_changed(new_amount)
signal energy_changed(new_energy)
signal scene_changed(new_scene)

func _process(delta):
	# 更新时间
	current_time += time_speed * delta / 60.0
	if current_time >= 24.0:
		current_time -= 24.0
		advance_day()
	emit_signal("time_changed", current_time)

func advance_day():
	current_day += 1
	current_energy = max_energy
	emit_signal("energy_changed", current_energy)
	if current_day > 28:
		current_day = 1
		advance_season()
	emit_signal("day_changed", current_day)

	# 更新作物
	var planting_system = get_node_or_null("/root/Main/PlantingSystem")
	if planting_system:
		planting_system.update_crops(current_day, current_season)

func advance_season():
	match current_season:
		"春":
			current_season = "夏"
		"夏":
			current_season = "秋"
		"秋":
			current_season = "冬"
		"冬":
			current_season = "春"
			current_year += 1
	emit_signal("season_changed", current_season)

func add_gold(amount):
	gold += amount
	emit_signal("gold_changed", gold)

func spend_gold(amount) -> bool:
	if gold >= amount:
		gold -= amount
		emit_signal("gold_changed", gold)
		return true
	return false

func get_time_string() -> String:
	var hour = int(current_time)
	var minute = int((current_time - hour) * 60)
	return "%02d:%02d" % [hour, minute]

func get_season_string() -> String:
	return "第" + str(current_year) + "年 " + current_season + " 第" + str(current_day) + "天"

func add_item(item_name, quantity = 1):
	if item_name in inventory:
		inventory[item_name] += quantity
	else:
		inventory[item_name] = quantity

func remove_item(item_name, quantity = 1) -> bool:
	if item_name in inventory:
		inventory[item_name] -= quantity
		if inventory[item_name] <= 0:
			inventory.erase(item_name)
		return true
	return false

func has_item(item_name, quantity = 1) -> bool:
	return item_name in inventory and inventory[item_name] >= quantity

func use_energy(amount: int) -> bool:
	if current_energy >= amount:
		current_energy -= amount
		emit_signal("energy_changed", current_energy)
		return true
	return false

func restore_energy(amount: int):
	current_energy = min(current_energy + amount, max_energy)
	emit_signal("energy_changed", current_energy)

func change_scene(new_scene: String):
	current_scene = new_scene
	emit_signal("scene_changed", new_scene)

func save_data() -> Dictionary:
	return {
		"time": {
			"current_time": current_time,
			"current_day": current_day,
			"current_season": current_season,
			"current_year": current_year
		},
		"player": {
			"gold": gold,
			"energy": current_energy,
			"inventory": inventory,
			"position": {"x": player_position.x, "y": player_position.y}
		},
		"scene": current_scene
	}

func load_data(data: Dictionary):
	if "time" in data:
		current_time = data["time"]["current_time"]
		current_day = data["time"]["current_day"]
		current_season = data["time"]["current_season"]
		current_year = data["time"]["current_year"]

	if "player" in data:
		gold = data["player"]["gold"]
		current_energy = data["player"]["energy"]
		inventory = data["player"]["inventory"]
		if "position" in data["player"]:
			player_position = Vector2(data["player"]["position"]["x"], data["player"]["position"]["y"])

	if "scene" in data:
		current_scene = data["scene"]
