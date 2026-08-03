extends Node

# 制作系统
var recipes = {
	"高级肥料": {
		"materials": {"肥料": 2, "萝卜": 1},
		"result": "高级肥料",
		"result_amount": 1,
		"description": "用肥料和萝卜制作高级肥料"
	},
	"萝卜汁": {
		"materials": {"萝卜": 3},
		"result": "萝卜汁",
		"result_amount": 1,
		"description": "用萝卜制作萝卜汁"
	},
	"西红柿酱": {
		"materials": {"西红柿": 3},
		"result": "西红柿酱",
		"result_amount": 1,
		"description": "用西红柿制作西红柿酱"
	},
	"南瓜派": {
		"materials": {"南瓜": 2, "面粉": 1},
		"result": "南瓜派",
		"result_amount": 1,
		"description": "用南瓜和面粉制作南瓜派"
	},
	"胡萝卜蛋糕": {
		"materials": {"胡萝卜": 2, "面粉": 1, "鸡蛋": 1},
		"result": "胡萝卜蛋糕",
		"result_amount": 1,
		"description": "用胡萝卜、面粉和鸡蛋制作蛋糕"
	}
}

signal crafting_success(recipe_name, result)
signal crafting_failed(recipe_name, reason)

func get_recipes() -> Dictionary:
	return recipes

func get_recipe(recipe_name: String) -> Dictionary:
	if recipe_name in recipes:
		return recipes[recipe_name]
	return {}

func can_craft(recipe_name: String) -> bool:
	if recipe_name not in recipes:
		return false

	var recipe = recipes[recipe_name]
	for material in recipe["materials"]:
		if not GameData.has_item(material, recipe["materials"][material]):
			return false
	return true

func craft(recipe_name: String) -> bool:
	if not can_craft(recipe_name):
		emit_signal("crafting_failed", recipe_name, "材料不足")
		return false

	var recipe = recipes[recipe_name]

	# 消耗材料
	for material in recipe["materials"]:
		GameData.remove_item(material, recipe["materials"][material])

	# 添加结果
	GameData.add_item(recipe["result"], recipe["result_amount"])

	emit_signal("crafting_success", recipe_name, recipe["result"])
	return true

func get_craftable_recipes() -> Array:
	var craftable = []
	for recipe_name in recipes:
		if can_craft(recipe_name):
			craftable.append(recipe_name)
	return craftable
