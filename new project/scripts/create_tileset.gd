@tool
extends EditorScript

# 在编辑器中运行此脚本来生成瓦片集
# 使用方法：在 Godot 编辑器中，工具 -> 运行脚本

const TILE_SIZE = 16
const ATLAS_COLS = 16
const ATLAS_ROWS = 4

func _run():
	print("开始生成瓦片集...")
	generate_tileset()
	print("瓦片集生成完成！")

static func generate_tileset():
	# 创建图集图像
	var atlas_width = TILE_SIZE * ATLAS_COLS
	var atlas_height = TILE_SIZE * ATLAS_ROWS
	var atlas_image = Image.create(atlas_width, atlas_height, false, Image.FORMAT_RGBA8)

	# 生成所有瓦片
	var tiles = {
		# 地面瓦片
		"grass": TilesetGenerator.create_grass_tile(),
		"grass_dark": TilesetGenerator.create_grass_dark_tile(),
		"dirt": TilesetGenerator.create_dirt_tile(),
		"farmland": TilesetGenerator.create_farmland_tile(),
		"path": TilesetGenerator.create_path_tile(),

		# 建筑瓦片
		"wood_wall": TilesetGenerator.create_wood_wall_tile(),
		"stone_wall": TilesetGenerator.create_stone_wall_tile(),
		"roof_red": TilesetGenerator.create_roof_tile("red"),
		"roof_blue": TilesetGenerator.create_roof_tile("blue"),
		"wall": TilesetGenerator.create_wall_tile(),
		"door": TilesetGenerator.create_door_tile(),
		"window": TilesetGenerator.create_window_tile(),

		# 装饰瓦片
		"tree": TilesetGenerator.create_tree_tile(),
		"flower_red": TilesetGenerator.create_flower_tile("red"),
		"flower_yellow": TilesetGenerator.create_flower_tile("yellow"),
		"flower_purple": TilesetGenerator.create_flower_tile("purple"),
		"fence": TilesetGenerator.create_fence_tile(),
	}

	# 将瓦片放置到图集中
	var index = 0
	for tile_name in tiles:
		var tile_image = tiles[tile_name]
		var col = index % ATLAS_COLS
		var row = index / ATLAS_COLS
		var x = col * TILE_SIZE
		var y = row * TILE_SIZE

		# 将瓦片绘制到图集
		for px in range(TILE_SIZE):
			for py in range(TILE_SIZE):
				var pixel = tile_image.get_pixel(px, py)
				atlas_image.set_pixel(x + px, y + py, pixel)

		index += 1

	# 保存图集图像
	var err = atlas_image.save_png("res://assets/tilesets/tileset_atlas.png")
	if err == OK:
		print("图集已保存: res://assets/tilesets/tileset_atlas.png")
	else:
		print("保存图集失败: ", err)

	# 创建 TileSet 资源
	var tileset = _create_tileset_from_atlas()

	# 保存 TileSet 资源
	err = ResourceSaver.save(tileset, "res://assets/tilesets/main_tileset.tres")
	if err == OK:
		print("TileSet 已保存: res://assets/tilesets/main_tileset.tres")
	else:
		print("保存 TileSet 失败: ", err)

static func _create_tileset_from_atlas() -> TileSet:
	var tileset = TileSet.new()
	tileset.tile_size = Vector2i(TILE_SIZE, TILE_SIZE)

	# 加载图集纹理
	var texture = load("res://assets/tilesets/tileset_atlas.png") as Texture2D
	if texture == null:
		print("无法加载图集纹理")
		return tileset

	# 创建图集源
	var source = TileSetAtlasSource.new()
	source.texture = texture
	source.texture_region_size = Vector2i(TILE_SIZE, TILE_SIZE)

	# 添加所有瓦片
	var tile_names = [
		"grass", "grass_dark", "dirt", "farmland", "path",
		"wood_wall", "stone_wall", "roof_red", "roof_blue",
		"wall", "door", "window", "tree",
		"flower_red", "flower_yellow", "flower_purple", "fence"
	]

	for i in range(tile_names.size()):
		var col = i % ATLAS_COLS
		var row = i / ATLAS_COLS
		var coords = Vector2i(col, row)

		# 创建瓦片
		source.create_tile(coords)

		# 设置瓦片名称（通过自定义数据）
		var data = source.get_tile_data(coords, 0)
		# 注意：需要先在 TileSet 中添加自定义数据层
		tileset.add_custom_data_layer()
		tileset.set_custom_data_layer_name(0, "tile_name")
		tileset.set_custom_data_layer_type(0, Variant.Type.TYPE_STRING)
		data.set_custom_data(0, tile_names[i])

		# 设置碰撞
		if tile_names[i] in ["wood_wall", "stone_wall", "wall", "tree", "fence"]:
			# 这些瓦片有碰撞
			tileset.add_physics_layer(0)
			var physics_layer_index = tileset.get_physics_layers_count() - 1

			# 创建碰撞多边形
			var polygon = PackedVector2Array([
				Vector2(0, 0),
				Vector2(TILE_SIZE, 0),
				Vector2(TILE_SIZE, TILE_SIZE),
				Vector2(0, TILE_SIZE)
			])

			data.set_collision_polygons_count(physics_layer_index, 1)
			data.set_collision_polygon_points(physics_layer_index, 0, polygon)

	# 添加源到 TileSet
	tileset.add_source(source, 0)

	# 设置地形
	_setup_terrain(tileset)

	return tileset

static func _setup_terrain(tileset: TileSet):
	# 添加地形集
	tileset.add_terrain_set(0)
	tileset.set_terrain_set_mode(0, TileSet.TERRAIN_SET_MATCH_CORNERS_AND_SIDES)

	# 草地地形
	tileset.add_terrain(0, 0)
	tileset.set_terrain_name(0, 0, "Grass")
	tileset.set_terrain_color(0, 0, Color(0.3, 0.7, 0.3))

	# 泥土地形
	tileset.add_terrain(0, 1)
	tileset.set_terrain_name(0, 1, "Dirt")
	tileset.set_terrain_color(0, 1, Color(0.5, 0.4, 0.3))

	# 水地形
	tileset.add_terrain(0, 2)
	tileset.set_terrain_name(0, 2, "Water")
	tileset.set_terrain_color(0, 2, Color(0.3, 0.5, 0.8))

	# 道路地形
	tileset.add_terrain(0, 3)
	tileset.set_terrain_name(0, 3, "Path")
	tileset.set_terrain_color(0, 3, Color(0.7, 0.6, 0.5))
