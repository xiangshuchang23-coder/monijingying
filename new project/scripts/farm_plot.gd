extends Area2D

# 农场地块
@export var grid_position: Vector2 = Vector2.ZERO
var plot_state = 0  # 0=空, 1=已锄, 2=已播种, 3=已浇水, 4=生长中, 5=可收获
var crop_name = ""
var day_planted = 0
var watered = false

var player_nearby = false

signal plot_interacted(grid_pos, action)

func _ready():
	# 连接信号
	connect("body_entered", _on_body_entered)
	connect("body_exited", _on_body_exited)

func _on_body_entered(body):
	if body.is_in_group("player"):
		player_nearby = true

func _on_body_exited(body):
	if body.is_in_group("player"):
		player_nearby = false

func _input_event(_viewport, event, _shape_idx):
	if event.is_action_pressed("interact") and player_nearby:
		interact()

func interact():
	var planting_system = get_node_or_null("/root/Main/PlantingSystem")

	if not planting_system:
		return

	match plot_state:
		0:  # 空地 - 锄地
			if GameData.has_item("锄头"):
				if GameData.use_energy(5):
					planting_system.till_soil(grid_position)
					plot_state = 1
					update_visual()
					emit_signal("plot_interacted", grid_position, "till")
		1:  # 已锄地 - 播种
			var seed_types = ["萝卜种子", "西红柿种子", "南瓜种子", "胡萝卜种子", "土豆种子"]
			var has_seed = false
			for seed in seed_types:
				if GameData.has_item(seed):
					has_seed = true
					break

			if has_seed:
				# 简化：自动选择第一个可用的种子
				var seed_name = ""
				if GameData.has_item("萝卜种子"):
					seed_name = "萝卜"
				elif GameData.has_item("西红柿种子"):
					seed_name = "西红柿"
				elif GameData.has_item("南瓜种子"):
					seed_name = "南瓜"
				elif GameData.has_item("胡萝卜种子"):
					seed_name = "胡萝卜"
				elif GameData.has_item("土豆种子"):
					seed_name = "土豆"

				if seed_name != "":
					if GameData.use_energy(3):
						planting_system.plant_crop(grid_position, seed_name)
						crop_name = seed_name
						plot_state = 2
						update_visual()
						emit_signal("plot_interacted", grid_position, "plant")
		2, 3, 4:  # 已播种/生长中 - 浇水
			if GameData.has_item("浇水壶"):
				if GameData.use_energy(2):
					planting_system.water_crop(grid_position)
					watered = true
					plot_state = 3
					update_visual()
					emit_signal("plot_interacted", grid_position, "water")
		5:  # 可收获 - 收获
			var result = planting_system.harvest_crop(grid_position)
			if result.size() > 0:
				GameData.add_item(result["crop"], result["amount"])
				GameData.add_gold(planting_system.crop_data[result["crop"]]["sell_price"])
				plot_state = 0
				crop_name = ""
				update_visual()
				emit_signal("plot_interacted", grid_position, "harvest")

func update_visual():
	# 更新地块外观
	match plot_state:
		0:  # 空地
			modulate = Color(0.6, 0.5, 0.3)  # 土地颜色
		1:  # 已锄地
			modulate = Color(0.5, 0.4, 0.2)  # 深土颜色
		2:  # 已播种
			modulate = Color(0.4, 0.6, 0.3)  # 绿色
		3:  # 已浇水
			modulate = Color(0.3, 0.5, 0.4)  # 湿土颜色
		4:  # 生长中
			modulate = Color(0.3, 0.7, 0.3)  # 更绿
		5:  # 可收获
			modulate = Color(0.8, 0.6, 0.2)  # 金色

func get_plot_info() -> Dictionary:
	return {
		"position": grid_position,
		"state": plot_state,
		"crop": crop_name,
		"watered": watered
	}
