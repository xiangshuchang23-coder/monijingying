class_name TilesetGenerator
extends Node

# 瓦片集生成器 - 创建像素风格的瓦片纹理

const TILE_SIZE = 16  # 瓦片大小

# 颜色调色板
const PALETTE = {
	# 草地
	"grass_dark": Color(0.2, 0.5, 0.2),
	"grass_base": Color(0.3, 0.65, 0.3),
	"grass_light": Color(0.4, 0.75, 0.4),
	"grass_highlight": Color(0.5, 0.85, 0.5),

	# 泥土
	"dirt_dark": Color(0.35, 0.25, 0.15),
	"dirt_base": Color(0.5, 0.38, 0.25),
	"dirt_light": Color(0.6, 0.48, 0.35),

	# 耕地
	"farm_dark": Color(0.3, 0.2, 0.12),
	"farm_base": Color(0.42, 0.3, 0.18),
	"farm_line": Color(0.35, 0.25, 0.15),

	# 道路
	"path_dark": Color(0.55, 0.48, 0.35),
	"path_base": Color(0.68, 0.6, 0.45),
	"path_light": Color(0.75, 0.68, 0.52),
	"path_stone": Color(0.72, 0.65, 0.5),

	# 水
	"water_dark": Color(0.15, 0.3, 0.6),
	"water_base": Color(0.25, 0.45, 0.75),
	"water_light": Color(0.35, 0.55, 0.85),
	"water_foam": Color(0.6, 0.75, 0.9),

	# 木头
	"wood_dark": Color(0.35, 0.22, 0.1),
	"wood_base": Color(0.5, 0.35, 0.18),
	"wood_light": Color(0.6, 0.45, 0.28),
	"wood_grain": Color(0.45, 0.3, 0.15),

	# 石头
	"stone_dark": Color(0.4, 0.4, 0.42),
	"stone_base": Color(0.55, 0.55, 0.58),
	"stone_light": Color(0.68, 0.68, 0.7),
	"stone_highlight": Color(0.75, 0.75, 0.78),

	# 屋顶（红色）
	"roof_dark": Color(0.55, 0.18, 0.12),
	"roof_base": Color(0.7, 0.25, 0.18),
	"roof_light": Color(0.8, 0.35, 0.25),

	# 屋顶（蓝色）
	"roof_blue_dark": Color(0.2, 0.3, 0.55),
	"roof_blue_base": Color(0.3, 0.4, 0.65),
	"roof_blue_light": Color(0.4, 0.5, 0.75),

	# 墙壁
	"wall_dark": Color(0.75, 0.7, 0.6),
	"wall_base": Color(0.85, 0.8, 0.7),
	"wall_light": Color(0.92, 0.88, 0.78),

	# 门
	"door_dark": Color(0.3, 0.2, 0.1),
	"door_base": Color(0.45, 0.32, 0.18),
	"door_handle": Color(0.8, 0.7, 0.3),

	# 窗户
	"window_frame": Color(0.4, 0.35, 0.25),
	"window_glass": Color(0.6, 0.8, 1.0, 0.8),
	"window_light": Color(0.8, 0.9, 1.0, 0.9),

	# 树叶
	"leaf_dark": Color(0.12, 0.35, 0.12),
	"leaf_base": Color(0.18, 0.48, 0.18),
	"leaf_light": Color(0.28, 0.58, 0.25),
	"leaf_highlight": Color(0.35, 0.65, 0.3),

	# 树干
	"trunk_dark": Color(0.3, 0.2, 0.1),
	"trunk_base": Color(0.42, 0.3, 0.18),
	"trunk_light": Color(0.5, 0.38, 0.25),

	# 花朵
	"flower_red": Color(0.9, 0.2, 0.2),
	"flower_yellow": Color(0.95, 0.85, 0.2),
	"flower_purple": Color(0.7, 0.3, 0.8),
	"flower_blue": Color(0.3, 0.5, 0.9),
	"flower_center": Color(0.95, 0.9, 0.3),

	# 栅栏
	"fence_dark": Color(0.45, 0.32, 0.18),
	"fence_base": Color(0.55, 0.4, 0.25),
	"fence_light": Color(0.65, 0.5, 0.35),

	# 皮肤
	"skin_base": Color(0.9, 0.75, 0.6),
	"skin_shadow": Color(0.8, 0.65, 0.5),

	# 头发
	"hair_brown": Color(0.4, 0.25, 0.12),
	"hair_blond": Color(0.85, 0.7, 0.4),

	# 衣服
	"shirt_blue": Color(0.3, 0.5, 0.8),
	"shirt_red": Color(0.8, 0.3, 0.25),
	"shirt_green": Color(0.3, 0.65, 0.35),
	"pants_brown": Color(0.45, 0.35, 0.25),
	"pants_blue": Color(0.25, 0.35, 0.6),
}

# 生成草地瓦片
static func create_grass_tile() -> Image:
	var image = Image.create(TILE_SIZE, TILE_SIZE, false, Image.FORMAT_RGBA8)
	image.fill(PALETTE.grass_base)

	# 添加纹理
	for x in range(TILE_SIZE):
		for y in range(TILE_SIZE):
			var noise = _pixel_noise(x, y, 0)
			if noise > 0.7:
				image.set_pixel(x, y, PALETTE.grass_light)
			elif noise < 0.3:
				image.set_pixel(x, y, PALETTE.grass_dark)

	# 添加草叶细节
	_add_grass_details(image)
	return image

# 生成深色草地瓦片
static func create_grass_dark_tile() -> Image:
	var image = Image.create(TILE_SIZE, TILE_SIZE, false, Image.FORMAT_RGBA8)
	image.fill(PALETTE.grass_dark)

	for x in range(TILE_SIZE):
		for y in range(TILE_SIZE):
			var noise = _pixel_noise(x, y, 10)
			if noise > 0.7:
				image.set_pixel(x, y, PALETTE.grass_base)
			elif noise < 0.3:
				image.set_pixel(x, y, Color(0.15, 0.4, 0.15))
	return image

# 生成泥土瓦片
static func create_dirt_tile() -> Image:
	var image = Image.create(TILE_SIZE, TILE_SIZE, false, Image.FORMAT_RGBA8)
	image.fill(PALETTE.dirt_base)

	for x in range(TILE_SIZE):
		for y in range(TILE_SIZE):
			var noise = _pixel_noise(x, y, 20)
			if noise > 0.65:
				image.set_pixel(x, y, PALETTE.dirt_light)
			elif noise < 0.35:
				image.set_pixel(x, y, PALETTE.dirt_dark)
	return image

# 生成耕地瓦片
static func create_farmland_tile() -> Image:
	var image = Image.create(TILE_SIZE, TILE_SIZE, false, Image.FORMAT_RGBA8)
	image.fill(PALETTE.farm_base)

	# 添加犁沟
	for y in range(TILE_SIZE):
		if y % 4 < 2:
			for x in range(TILE_SIZE):
				image.set_pixel(x, y, PALETTE.farm_line)

	# 添加细节
	for x in range(TILE_SIZE):
		for y in range(TILE_SIZE):
			var noise = _pixel_noise(x, y, 30)
			if noise < 0.2:
				image.set_pixel(x, y, PALETTE.farm_dark)
	return image

# 生成道路瓦片
static func create_path_tile() -> Image:
	var image = Image.create(TILE_SIZE, TILE_SIZE, false, Image.FORMAT_RGBA8)
	image.fill(PALETTE.path_base)

	for x in range(TILE_SIZE):
		for y in range(TILE_SIZE):
			var noise = _pixel_noise(x, y, 40)
			if noise > 0.7:
				image.set_pixel(x, y, PALETTE.path_light)
			elif noise < 0.3:
				image.set_pixel(x, y, PALETTE.path_dark)
			elif noise > 0.6 and noise < 0.65:
				image.set_pixel(x, y, PALETTE.path_stone)
	return image

# 生成水瓦片
static func create_water_tile(frame: int = 0) -> Image:
	var image = Image.create(TILE_SIZE, TILE_SIZE, false, Image.FORMAT_RGBA8)
	image.fill(PALETTE.water_base)

	for x in range(TILE_SIZE):
		for y in range(TILE_SIZE):
			var wave = sin((x + frame * 2) * 0.4 + y * 0.3) * 0.5 + 0.5
			if wave > 0.65:
				image.set_pixel(x, y, PALETTE.water_light)
			elif wave < 0.35:
				image.set_pixel(x, y, PALETTE.water_dark)

	# 添加泡沫
	for i in range(3):
		var fx = (i * 5 + frame) % TILE_SIZE
		var fy = (i * 3 + frame * 2) % TILE_SIZE
		if fx < TILE_SIZE and fy < TILE_SIZE:
			image.set_pixel(fx, fy, PALETTE.water_foam)
	return image

# 生成木墙瓦片
static func create_wood_wall_tile() -> Image:
	var image = Image.create(TILE_SIZE, TILE_SIZE, false, Image.FORMAT_RGBA8)
	image.fill(PALETTE.wood_base)

	# 木纹
	for x in range(TILE_SIZE):
		if x % 4 == 0:
			for y in range(TILE_SIZE):
				image.set_pixel(x, y, PALETTE.wood_grain)

	for x in range(TILE_SIZE):
		for y in range(TILE_SIZE):
			var noise = _pixel_noise(x, y, 50)
			if noise < 0.25:
				image.set_pixel(x, y, PALETTE.wood_dark)
			elif noise > 0.75:
				image.set_pixel(x, y, PALETTE.wood_light)
	return image

# 生成石墙瓦片
static func create_stone_wall_tile() -> Image:
	var image = Image.create(TILE_SIZE, TILE_SIZE, false, Image.FORMAT_RGBA8)
	image.fill(PALETTE.stone_base)

	# 砖块纹理
	for x in range(TILE_SIZE):
		for y in range(TILE_SIZE):
			# 水平接缝
			if y % 8 == 0:
				image.set_pixel(x, y, PALETTE.stone_dark)
			# 垂直接缝（错开）
			elif x % 8 == 0 and (y / 8) % 2 == 0:
				image.set_pixel(x, y, PALETTE.stone_dark)
			elif (x + 4) % 8 == 0 and (y / 8) % 2 == 1:
				image.set_pixel(x, y, PALETTE.stone_dark)
			else:
				var noise = _pixel_noise(x, y, 60)
				if noise > 0.7:
					image.set_pixel(x, y, PALETTE.stone_light)
				elif noise < 0.3:
					image.set_pixel(x, y, PALETTE.stone_dark)
	return image

# 生成屋顶瓦片
static func create_roof_tile(color: String = "red") -> Image:
	var image = Image.create(TILE_SIZE, TILE_SIZE, false, Image.FORMAT_RGBA8)
	var base_color = PALETTE.roof_base if color == "red" else PALETTE.roof_blue_base
	var dark_color = PALETTE.roof_dark if color == "red" else PALETTE.roof_blue_dark
	var light_color = PALETTE.roof_light if color == "red" else PALETTE.roof_blue_light

	image.fill(base_color)

	# 瓦片纹理
	for x in range(TILE_SIZE):
		for y in range(TILE_SIZE):
			if (x + y) % 6 < 3:
				image.set_pixel(x, y, dark_color)
			elif (x + y) % 6 == 0:
				image.set_pixel(x, y, light_color)
	return image

# 生成墙壁瓦片
static func create_wall_tile() -> Image:
	var image = Image.create(TILE_SIZE, TILE_SIZE, false, Image.FORMAT_RGBA8)
	image.fill(PALETTE.wall_base)

	for x in range(TILE_SIZE):
		for y in range(TILE_SIZE):
			var noise = _pixel_noise(x, y, 70)
			if noise > 0.7:
				image.set_pixel(x, y, PALETTE.wall_light)
			elif noise < 0.3:
				image.set_pixel(x, y, PALETTE.wall_dark)
	return image

# 生成门瓦片
static func create_door_tile() -> Image:
	var image = Image.create(TILE_SIZE, TILE_SIZE, false, Image.FORMAT_RGBA8)
	image.fill(PALETTE.door_base)

	# 门框
	for x in range(TILE_SIZE):
		image.set_pixel(x, 0, PALETTE.door_dark)
		image.set_pixel(x, TILE_SIZE - 1, PALETTE.door_dark)
	for y in range(TILE_SIZE):
		image.set_pixel(0, y, PALETTE.door_dark)
		image.set_pixel(TILE_SIZE - 1, y, PALETTE.door_dark)

	# 门把手
	image.set_pixel(TILE_SIZE - 4, TILE_SIZE / 2, PALETTE.door_handle)
	image.set_pixel(TILE_SIZE - 4, TILE_SIZE / 2 + 1, PALETTE.door_handle)
	return image

# 生成窗户瓦片
static func create_window_tile() -> Image:
	var image = Image.create(TILE_SIZE, TILE_SIZE, false, Image.FORMAT_RGBA8)
	image.fill(PALETTE.wall_base)

	# 窗框
	for x in range(3, TILE_SIZE - 3):
		for y in range(3, TILE_SIZE - 3):
			if x == 3 or x == TILE_SIZE - 4 or y == 3 or y == TILE_SIZE - 4:
				image.set_pixel(x, y, PALETTE.window_frame)
			else:
				image.set_pixel(x, y, PALETTE.window_glass)

	# 十字窗框
	for i in range(4, TILE_SIZE - 4):
		image.set_pixel(i, TILE_SIZE / 2, PALETTE.window_frame)
		image.set_pixel(TILE_SIZE / 2, i, PALETTE.window_frame)

	# 玻璃反光
	image.set_pixel(5, 5, PALETTE.window_light)
	image.set_pixel(6, 5, PALETTE.window_light)
	image.set_pixel(5, 6, PALETTE.window_light)
	return image

# 生成树木瓦片
static func create_tree_tile() -> Image:
	var image = Image.create(TILE_SIZE, TILE_SIZE, false, Image.FORMAT_RGBA8)
	image.fill(Color(0, 0, 0, 0))  # 透明背景

	# 树冠
	var center_x = TILE_SIZE / 2
	var center_y = TILE_SIZE / 2 - 2

	for x in range(TILE_SIZE):
		for y in range(TILE_SIZE):
			var dist = Vector2(x - center_x, y - center_y).length()
			if dist < 6:
				var noise = _pixel_noise(x, y, 80)
				if noise > 0.6:
					image.set_pixel(x, y, PALETTE.leaf_light)
				elif noise < 0.3:
					image.set_pixel(x, y, PALETTE.leaf_dark)
				else:
					image.set_pixel(x, y, PALETTE.leaf_base)
			elif dist < 7 and randf() > 0.5:
				image.set_pixel(x, y, PALETTE.leaf_highlight)

	# 树干
	for x in range(center_x - 1, center_x + 1):
		for y in range(center_y + 4, TILE_SIZE):
			image.set_pixel(x, y, PALETTE.trunk_base)
			if x == center_x - 1:
				image.set_pixel(x, y, PALETTE.trunk_dark)
	return image

# 生成花朵瓦片
static func create_flower_tile(color: String = "red") -> Image:
	var image = Image.create(TILE_SIZE, TILE_SIZE, false, Image.FORMAT_RGBA8)
	image.fill(PALETTE.grass_base)

	var flower_color = PALETTE.flower_red
	match color:
		"red": flower_color = PALETTE.flower_red
		"yellow": flower_color = PALETTE.flower_yellow
		"purple": flower_color = PALETTE.flower_purple
		"blue": flower_color = PALETTE.flower_blue

	# 花朵
	var cx = TILE_SIZE / 2
	var cy = TILE_SIZE / 2
	image.set_pixel(cx, cy, PALETTE.flower_center)
	image.set_pixel(cx - 1, cy, flower_color)
	image.set_pixel(cx + 1, cy, flower_color)
	image.set_pixel(cx, cy - 1, flower_color)
	image.set_pixel(cx, cy + 1, flower_color)

	# 茎
	image.set_pixel(cx, cy + 2, PALETTE.grass_dark)
	image.set_pixel(cx, cy + 3, PALETTE.grass_dark)
	return image

# 生成栅栏瓦片
static func create_fence_tile() -> Image:
	var image = Image.create(TILE_SIZE, TILE_SIZE, false, Image.FORMAT_RGBA8)
	image.fill(Color(0, 0, 0, 0))  # 透明背景

	# 垂直栅栏条
	for y in range(2, TILE_SIZE - 2):
		image.set_pixel(4, y, PALETTE.fence_base)
		image.set_pixel(TILE_SIZE - 5, y, PALETTE.fence_base)
		if y == 4 or y == TILE_SIZE - 5:
			for x in range(4, TILE_SIZE - 4):
				image.set_pixel(x, y, PALETTE.fence_base)
				if y % 2 == 0:
					image.set_pixel(x, y, PALETTE.fence_light)
	return image

# 生成玩家精灵
static func create_player_sprite(direction: String = "down", frame: int = 0) -> Image:
	var image = Image.create(TILE_SIZE, TILE_SIZE, false, Image.FORMAT_RGBA8)
	image.fill(Color(0, 0, 0, 0))

	var cx = TILE_SIZE / 2
	var cy = TILE_SIZE / 2

	# 头部
	for x in range(cx - 2, cx + 2):
		for y in range(2, 6):
			image.set_pixel(x, y, PALETTE.skin_base)

	# 头发
	for x in range(cx - 3, cx + 3):
		image.set_pixel(x, 1, PALETTE.hair_brown)
		image.set_pixel(x, 2, PALETTE.hair_brown)

	# 眼睛
	match direction:
		"down":
			image.set_pixel(cx - 1, 4, Color(0.1, 0.1, 0.1))
			image.set_pixel(cx + 1, 4, Color(0.1, 0.1, 0.1))
		"up":
			pass  # 背面看不到眼睛
		"left":
			image.set_pixel(cx - 2, 4, Color(0.1, 0.1, 0.1))
		"right":
			image.set_pixel(cx + 1, 4, Color(0.1, 0.1, 0.1))

	# 身体
	for x in range(cx - 2, cx + 2):
		for y in range(6, 10):
			image.set_pixel(x, y, PALETTE.shirt_blue)

	# 腿
	var leg_offset = 0
	if frame == 1:
		leg_offset = 1
	for x in range(cx - 2, cx):
		for y in range(10, 14):
			image.set_pixel(x, y + leg_offset, PALETTE.pants_brown)
	for x in range(cx, cx + 2):
		for y in range(10, 14):
			image.set_pixel(x, y - leg_offset, PALETTE.pants_brown)

	return image

# 生成NPC精灵
static func create_npc_sprite(hair_color: String = "brown", shirt_color: String = "red") -> Image:
	var image = Image.create(TILE_SIZE, TILE_SIZE, false, Image.FORMAT_RGBA8)
	image.fill(Color(0, 0, 0, 0))

	var cx = TILE_SIZE / 2
	var hair = PALETTE.hair_brown if hair_color == "brown" else PALETTE.hair_blond
	var shirt = PALETTE.shirt_red
	match shirt_color:
		"red": shirt = PALETTE.shirt_red
		"green": shirt = PALETTE.shirt_green
		"blue": shirt = PALETTE.shirt_blue

	# 头部
	for x in range(cx - 2, cx + 2):
		for y in range(2, 6):
			image.set_pixel(x, y, PALETTE.skin_base)

	# 头发
	for x in range(cx - 3, cx + 3):
		image.set_pixel(x, 1, hair)
		image.set_pixel(x, 2, hair)

	# 眼睛
	image.set_pixel(cx - 1, 4, Color(0.1, 0.1, 0.1))
	image.set_pixel(cx + 1, 4, Color(0.1, 0.1, 0.1))

	# 身体
	for x in range(cx - 2, cx + 2):
		for y in range(6, 10):
			image.set_pixel(x, y, shirt)

	# 腿
	for x in range(cx - 2, cx):
		for y in range(10, 14):
			image.set_pixel(x, y, PALETTE.pants_brown)
	for x in range(cx, cx + 2):
		for y in range(10, 14):
			image.set_pixel(x, y, PALETTE.pants_brown)

	return image

# 简单噪声函数
static func _pixel_noise(x: int, y: int, seed: int) -> float:
	var n = x + y * 57 + seed * 131
	n = (n << 13) ^ n
	return (1.0 - ((n * (n * n * 15731 + 789221) + 1376312589) & 0x7fffffff) / 1073741824.0) * 0.5 + 0.5

# 添加草叶细节
static func _add_grass_details(image: Image):
	for i in range(8):
		var x = randi() % TILE_SIZE
		var y = randi() % TILE_SIZE
		if image.get_pixel(x, y).get_luminance() > 0.3:
			image.set_pixel(x, y, PALETTE.grass_highlight)
