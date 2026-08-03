extends Node

# 游戏管理器 - 现在使用 GameData autoload 作为数据源
# 这个节点主要负责协调各个系统

func _ready():
	# 连接 GameData 信号
	GameData.connect("time_changed", _on_time_changed)
	GameData.connect("day_changed", _on_day_changed)
	GameData.connect("season_changed", _on_season_changed)

func _on_time_changed(new_time):
	# 可以在这里处理时间相关的逻辑
	pass

func _on_day_changed(new_day):
	# 更新作物
	var planting_system = get_node_or_null("../PlantingSystem")
	if planting_system:
		planting_system.update_crops(GameData.current_day, GameData.current_season)

func _on_season_changed(new_season):
	# 季节变化时的处理
	pass

# 以下函数现在委托给 GameData
func add_gold(amount):
	GameData.add_gold(amount)

func spend_gold(amount) -> bool:
	return GameData.spend_gold(amount)

func add_item(item_name, quantity = 1):
	GameData.add_item(item_name, quantity)

func remove_item(item_name, quantity = 1) -> bool:
	return GameData.remove_item(item_name, quantity)

func has_item(item_name, quantity = 1) -> bool:
	return GameData.has_item(item_name, quantity)

func use_energy(amount: int) -> bool:
	return GameData.use_energy(amount)

func restore_energy(amount: int):
	GameData.restore_energy(amount)
