extends Node

# 瓦片生成器 - 在游戏启动时生成瓦片图片

const TILE_SIZE = 16
const OUTPUT_DIR = "res://assets/tilesets/"

func _ready():
	# 延迟执行，确保场景加载完成
	await get_tree().process_frame

	# 检查是否已生成（避免重复生成）
	if FileAccess.file_exists(OUTPUT_DIR + "grass.png"):
		print("瓦片已存在，跳过生成")
		return

	# 确保输出目录存在
	var dir = DirAccess.open("res://")
	if dir:
		dir.make_dir_recursive("assets/tilesets")

	# 生成所有瓦片
	generate_all_tiles()

	# 生成玩家精灵
	generate_player_sprites()

	# 生成NPC精灵
	generate_npc_sprites()

	print("所有瓦片和精灵已生成！")

func generate_all_tiles():
	var tiles = {
		# 地面
		"grass": TilesetGenerator.create_grass_tile(),
		"grass_dark": TilesetGenerator.create_grass_dark_tile(),
		"dirt": TilesetGenerator.create_dirt_tile(),
		"farmland": TilesetGenerator.create_farmland_tile(),
		"path": TilesetGenerator.create_path_tile(),

		# 建筑
		"wood_wall": TilesetGenerator.create_wood_wall_tile(),
		"stone_wall": TilesetGenerator.create_stone_wall_tile(),
		"roof_red": TilesetGenerator.create_roof_tile("red"),
		"roof_blue": TilesetGenerator.create_roof_tile("blue"),
		"wall": TilesetGenerator.create_wall_tile(),
		"door": TilesetGenerator.create_door_tile(),
		"window": TilesetGenerator.create_window_tile(),

		# 装饰
		"tree": TilesetGenerator.create_tree_tile(),
		"flower_red": TilesetGenerator.create_flower_tile("red"),
		"flower_yellow": TilesetGenerator.create_flower_tile("yellow"),
		"flower_purple": TilesetGenerator.create_flower_tile("purple"),
		"flower_blue": TilesetGenerator.create_flower_tile("blue"),
		"fence": TilesetGenerator.create_fence_tile(),
	}

	for tile_name in tiles:
		var image = tiles[tile_name]
		var path = OUTPUT_DIR + tile_name + ".png"
		var err = image.save_png(path)
		if err == OK:
			print("已生成: ", path)
		else:
			print("生成失败: ", path, " 错误: ", err)

	# 生成水动画帧
	for i in range(4):
		var image = TilesetGenerator.create_water_tile(i)
		var path = OUTPUT_DIR + "water_" + str(i) + ".png"
		image.save_png(path)

func generate_player_sprites():
	var directions = ["down", "up", "left", "right"]
	for dir in directions:
		for frame in range(2):
			var image = TilesetGenerator.create_player_sprite(dir, frame)
			var path = OUTPUT_DIR + "player_" + dir + "_" + str(frame) + ".png"
			var err = image.save_png(path)
			if err == OK:
				print("已生成: ", path)

func generate_npc_sprites():
	var npcs = [
		{"name": "villager1", "hair": "brown", "shirt": "red"},
		{"name": "villager2", "hair": "blond", "shirt": "green"},
		{"name": "merchant", "hair": "brown", "shirt": "blue"},
	]

	for npc in npcs:
		var image = TilesetGenerator.create_npc_sprite(npc.hair, npc.shirt)
		var path = OUTPUT_DIR + npc.name + ".png"
		var err = image.save_png(path)
		if err == OK:
			print("已生成: ", path)
