extends Node

# 种植系统
enum SoilState { EMPTY, TILLED, PLANTED, WATERED, GROWING, READY }
enum CropStage { SEED, SPROUT, GROWING, MATURE, HARVEST }

# 作物数据
var crop_data = {
	"萝卜": {
		"growth_days": 5,
		"sell_price": 50,
		"season": "春",
		"stages": ["seed", "sprout", "growing", "mature", "harvest"]
	},
	"西红柿": {
		"growth_days": 8,
		"sell_price": 80,
		"season": "夏",
		"stages": ["seed", "sprout", "growing", "mature", "harvest"]
	},
	"南瓜": {
		"growth_days": 10,
		"sell_price": 120,
		"season": "秋",
		"stages": ["seed", "sprout", "growing", "mature", "harvest"]
	},
	"胡萝卜": {
		"growth_days": 6,
		"sell_price": 60,
		"season": "春",
		"stages": ["seed", "sprout", "growing", "mature", "harvest"]
	},
	"土豆": {
		"growth_days": 7,
		"sell_price": 70,
		"season": "春",
		"stages": ["seed", "sprout", "growing", "mature", "harvest"]
	}
}

# 土地状态
var farm_plots = {}
var plot_size = 32

signal plot_tilled(position)
signal crop_planted(position, crop_name)
signal crop_watered(position)
signal crop_harvested(position, crop_name, amount)
signal crop_withered(position)

func _ready():
	# 初始化农场土地
	for x in range(8):
		for y in range(6):
			var pos = Vector2(x, y)
			farm_plots[pos] = {
				"state": SoilState.EMPTY,
				"crop": "",
				"day_planted": 0,
				"watered": false,
				"stage": 0
			}

func till_soil(grid_pos: Vector2) -> bool:
	if grid_pos in farm_plots:
		var plot = farm_plots[grid_pos]
		if plot["state"] == SoilState.EMPTY:
			plot["state"] = SoilState.TILLED
			emit_signal("plot_tilled", grid_pos * plot_size)
			return true
	return false

func plant_crop(grid_pos: Vector2, crop_name: String) -> bool:
	if grid_pos in farm_plots and crop_name in crop_data:
		var plot = farm_plots[grid_pos]

		if plot["state"] == SoilState.TILLED:
			plot["state"] = SoilState.PLANTED
			plot["crop"] = crop_name
			plot["day_planted"] = GameData.current_day
			plot["stage"] = CropStage.SEED
			emit_signal("crop_planted", grid_pos * plot_size, crop_name)
			return true
	return false

func water_crop(grid_pos: Vector2) -> bool:
	if grid_pos in farm_plots:
		var plot = farm_plots[grid_pos]
		if plot["state"] == SoilState.PLANTED or plot["state"] == SoilState.GROWING:
			plot["watered"] = true
			plot["state"] = SoilState.WATERED
			emit_signal("crop_watered", grid_pos * plot_size)
			return true
	return false

func harvest_crop(grid_pos: Vector2) -> Dictionary:
	if grid_pos in farm_plots:
		var plot = farm_plots[grid_pos]
		if plot["state"] == SoilState.READY:
			var crop_name = plot["crop"]
			var amount = 1
			plot["state"] = SoilState.EMPTY
			plot["crop"] = ""
			plot["day_planted"] = 0
			plot["watered"] = false
			plot["stage"] = 0
			emit_signal("crop_harvested", grid_pos * plot_size, crop_name, amount)
			return {"crop": crop_name, "amount": amount}
	return {}

func update_crops(current_day: int, current_season: String):
	for grid_pos in farm_plots:
		var plot = farm_plots[grid_pos]
		if plot["state"] == SoilState.PLANTED or plot["state"] == SoilState.WATERED:
			var crop_name = plot["crop"]
			if crop_name in crop_data:
				var crop = crop_data[crop_name]
				var days_passed = current_day - plot["day_planted"]

				# 检查季节
				if crop["season"] != current_season:
					plot["state"] = SoilState.EMPTY
					plot["crop"] = ""
					emit_signal("crop_withered", grid_pos * plot_size)
					continue

				# 更新生长阶段
				var stage = min(days_passed, CropStage.HARVEST)
				plot["stage"] = stage

				# 检查是否成熟
				if days_passed >= crop["growth_days"]:
					plot["state"] = SoilState.READY

func get_plot_info(grid_pos: Vector2) -> Dictionary:
	if grid_pos in farm_plots:
		return farm_plots[grid_pos]
	return {}

func save_data() -> Dictionary:
	var plots_data = {}
	for grid_pos in farm_plots:
		var plot = farm_plots[grid_pos]
		plots_data[str(grid_pos.x) + "," + str(grid_pos.y)] = {
			"state": plot["state"],
			"crop": plot["crop"],
			"day_planted": plot["day_planted"],
			"watered": plot["watered"],
			"stage": plot["stage"]
		}
	return {"plots": plots_data}

func load_data(data: Dictionary):
	if "plots" in data:
		for key in data["plots"]:
			var parts = key.split(",")
			if parts.size() == 2:
				var grid_pos = Vector2(int(parts[0]), int(parts[1]))
				if grid_pos in farm_plots:
					var plot_data = data["plots"][key]
					farm_plots[grid_pos] = {
						"state": plot_data["state"],
						"crop": plot_data["crop"],
						"day_planted": plot_data["day_planted"],
						"watered": plot_data["watered"],
						"stage": plot_data["stage"]
					}
