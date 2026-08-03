class_name PixelArtHelper

# 像素艺术工具类 - 生成像素风格纹理

# 生成草地纹理
static func create_grass_texture(width: int = 16, height: int = 16) -> ImageTexture:
	var image = Image.create(width, height, false, Image.FORMAT_RGBA8)
	var base_color = Color(0.298, 0.686, 0.314)  # 基础绿色
	var dark_color = Color(0.2, 0.55, 0.25)       # 深绿色
	var light_color = Color(0.4, 0.78, 0.4)       # 浅绿色

	# 填充基础色
	image.fill(base_color)

	# 添加草地纹理（随机深浅变化）
	for x in range(width):
		for y in range(height):
			var noise_val = _simple_noise(x, y)
			if noise_val > 0.7:
				image.set_pixel(x, y, light_color)
			elif noise_val < 0.3:
				image.set_pixel(x, y, dark_color)

	# 添加草叶细节
	for i in range(width * height / 8):
		var x = randi() % width
		var y = randi() % height
		if randf() > 0.5:
			image.set_pixel(x, y, light_color)

	return ImageTexture.create_from_image(image)

# 生成泥土纹理
static func create_dirt_texture(width: int = 16, height: int = 16) -> ImageTexture:
	var image = Image.create(width, height, false, Image.FORMAT_RGBA8)
	var base_color = Color(0.55, 0.4, 0.28)      # 基础棕色
	var dark_color = Color(0.4, 0.3, 0.2)         # 深棕色
	var light_color = Color(0.65, 0.5, 0.35)      # 浅棕色

	image.fill(base_color)

	# 添加泥土纹理
	for x in range(width):
		for y in range(height):
			var noise_val = _simple_noise(x + 50, y + 50)
			if noise_val > 0.6:
				image.set_pixel(x, y, light_color)
			elif noise_val < 0.4:
				image.set_pixel(x, y, dark_color)

	return ImageTexture.create_from_image(image)

# 生成耕地纹理
static func create_farmland_texture(width: int = 16, height: int = 16) -> ImageTexture:
	var image = Image.create(width, height, false, Image.FORMAT_RGBA8)
	var base_color = Color(0.45, 0.32, 0.2)       # 深棕色
	var line_color = Color(0.35, 0.25, 0.15)       # 犁沟色

	image.fill(base_color)

	# 添加犁沟纹理（水平线条）
	for y in range(height):
		if y % 4 < 2:
			for x in range(width):
				image.set_pixel(x, y, line_color)

	return ImageTexture.create_from_image(image)

# 生成道路纹理
static func create_path_texture(width: int = 16, height: int = 16) -> ImageTexture:
	var image = Image.create(width, height, false, Image.FORMAT_RGBA8)
	var base_color = Color(0.72, 0.63, 0.48)      # 沙色
	var dark_color = Color(0.6, 0.52, 0.38)        # 深沙色
	var stone_color = Color(0.75, 0.7, 0.6)        # 石头色

	image.fill(base_color)

	# 添加石头纹理
	for x in range(width):
		for y in range(height):
			var noise_val = _simple_noise(x + 100, y + 100)
			if noise_val > 0.75:
				image.set_pixel(x, y, stone_color)
			elif noise_val < 0.35:
				image.set_pixel(x, y, dark_color)

	return ImageTexture.create_from_image(image)

# 生成木墙纹理
static func create_wood_texture(width: int = 16, height: int = 16) -> ImageTexture:
	var image = Image.create(width, height, false, Image.FORMAT_RGBA8)
	var base_color = Color(0.6, 0.45, 0.25)       # 木头色
	var dark_color = Color(0.5, 0.35, 0.2)         # 深木头色
	var line_color = Color(0.55, 0.4, 0.22)        # 木纹色

	image.fill(base_color)

	# 添加木纹（垂直线条）
	for x in range(width):
		if x % 4 == 0:
			for y in range(height):
				image.set_pixel(x, y, line_color)

	# 添加细节
	for x in range(width):
		for y in range(height):
			var noise_val = _simple_noise(x + 200, y + 200)
			if noise_val < 0.3:
				image.set_pixel(x, y, dark_color)

	return ImageTexture.create_from_image(image)

# 生成屋顶纹理
static func create_roof_texture(width: int = 16, height: int = 16, color: Color = Color(0.8, 0.3, 0.2)) -> ImageTexture:
	var image = Image.create(width, height, false, Image.FORMAT_RGBA8)
	var dark_color = color.darkened(0.3)
	var light_color = color.lightened(0.2)

	image.fill(color)

	# 添加瓦片纹理
	for x in range(width):
		for y in range(height):
			if (x + y) % 6 < 3:
				image.set_pixel(x, y, dark_color)
			elif (x + y) % 6 == 0:
				image.set_pixel(x, y, light_color)

	return ImageTexture.create_from_image(image)

# 生成水纹理
static func create_water_texture(width: int = 16, height: int = 16) -> ImageTexture:
	var image = Image.create(width, height, false, Image.FORMAT_RGBA8)
	var base_color = Color(0.3, 0.5, 0.8, 0.8)    # 水蓝色
	var light_color = Color(0.4, 0.6, 0.9, 0.9)    # 浅蓝色
	var dark_color = Color(0.2, 0.4, 0.7, 0.8)     # 深蓝色

	image.fill(base_color)

	# 添加波纹效果
	for x in range(width):
		for y in range(height):
			var wave = sin(x * 0.5 + y * 0.3) * 0.5 + 0.5
			if wave > 0.6:
				image.set_pixel(x, y, light_color)
			elif wave < 0.4:
				image.set_pixel(x, y, dark_color)

	return ImageTexture.create_from_image(image)

# 生成石头纹理
static func create_stone_texture(width: int = 16, height: int = 16) -> ImageTexture:
	var image = Image.create(width, height, false, Image.FORMAT_RGBA8)
	var base_color = Color(0.6, 0.6, 0.6)         # 灰色
	var dark_color = Color(0.45, 0.45, 0.45)       # 深灰色
	var light_color = Color(0.7, 0.7, 0.7)         # 浅灰色

	image.fill(base_color)

	# 添加石头纹理
	for x in range(width):
		for y in range(height):
			var noise_val = _simple_noise(x + 300, y + 300)
			if noise_val > 0.7:
				image.set_pixel(x, y, light_color)
			elif noise_val < 0.3:
				image.set_pixel(x, y, dark_color)

	return ImageTexture.create_from_image(image)

# 简单噪声函数
static func _simple_noise(x: int, y: int) -> float:
	var n = x + y * 57
	n = (n << 13) ^ n
	return (1.0 - ((n * (n * n * 15731 + 789221) + 1376312589) & 0x7fffffff) / 1073741824.0) * 0.5 + 0.5

# 创建像素风格精灵节点
static func create_pixel_sprite(texture: ImageTexture, size: Vector2 = Vector2(16, 16)) -> Sprite2D:
	var sprite = Sprite2D.new()
	sprite.texture = texture
	sprite.scale = size / Vector2(texture.get_width(), texture.get_height())
	return sprite
