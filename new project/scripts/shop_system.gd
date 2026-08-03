extends Node

# 商店系统
var shop_items = {
	# 种子
	"萝卜种子": {"price": 20, "type": "seed", "season": "春", "description": "春季作物，5天成熟"},
	"西红柿种子": {"price": 35, "type": "seed", "season": "夏", "description": "夏季作物，8天成熟"},
	"南瓜种子": {"price": 45, "type": "seed", "season": "秋", "description": "秋季作物，10天成熟"},
	"胡萝卜种子": {"price": 25, "type": "seed", "season": "春", "description": "春季作物，6天成熟"},
	"土豆种子": {"price": 30, "type": "seed", "season": "春", "description": "春季作物，7天成熟"},
	# 工具
	"浇水壶": {"price": 100, "type": "tool", "description": "用于给作物浇水"},
	"锄头": {"price": 80, "type": "tool", "description": "用于开垦土地"},
	"镰刀": {"price": 120, "type": "tool", "description": "用于收割作物"},
	"斧头": {"price": 150, "type": "tool", "description": "用于砍伐树木"},
	# 物品
	"肥料": {"price": 15, "type": "item", "description": "加速作物生长"},
	"高级肥料": {"price": 30, "type": "item", "description": "大幅加速作物生长"}
}

signal shop_opened()
signal shop_closed()
signal purchase_success(item_name, price)
signal purchase_failed(item_name, reason)

var is_shop_open = false

func open_shop():
	is_shop_open = true
	emit_signal("shop_opened")

func close_shop():
	is_shop_open = false
	emit_signal("shop_closed")

func get_shop_items() -> Dictionary:
	return shop_items

func buy_item(item_name: String) -> bool:
	if item_name in shop_items:
		var item = shop_items[item_name]
		if GameData.spend_gold(item["price"]):
			GameData.add_item(item_name)
			emit_signal("purchase_success", item_name, item["price"])
			return true
		else:
			emit_signal("purchase_failed", item_name, "金币不足")
			return false
	emit_signal("purchase_failed", item_name, "物品不存在")
	return false

func get_item_info(item_name: String) -> Dictionary:
	if item_name in shop_items:
		return shop_items[item_name]
	return {}
