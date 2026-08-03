extends Node

# 瓦片集初始化脚本 - 在游戏启动时生成瓦片集

var tileset: TileSet

func _ready():
	# 生成瓦片集
	tileset = create_tileset()

	# 保存瓦片集资源
	var err = ResourceSaver.save(tileset, "res://assets/tilesets/main_tileset.tres")
	if err == OK:
		print("瓦片集已保存: res://assets/tilesets/main_tileset.tres")
	else:
		print("保存瓦片集失败: ", err)

func create_tileset() -> TileSet:
	var ts = TileSet.new()
	ts.tile_size = Vector2i(16, 16)

	# 创建纹理源
	var source_id = 0

	# === 地面瓦片 ===

	# 草地
	_add_tile(ts, source_id, "grass", TilesetGenerator.create_grass_tile(), Vector2i(0, 0))
	_add_tile(ts, source_id, "grass_dark", TilesetGenerator.create_grass_dark_tile(), Vector2i(1, 0))

	# 泥土
	_add_tile(ts, source_id, "dirt", TilesetGenerator.create_dirt_tile(), Vector2i(2, 0))

	# 耕地
	_add_tile(ts, source_id, "farmland", TilesetGenerator.create_farmland_tile(), Vector2i(3, 0))

	# 道路
	_add_tile(ts, source_id, "path", TilesetGenerator.create_path_tile(), Vector2i(4, 0))

	# 水（动画）
	var water_source = TileSetAtlasSource.new()
	var water_frames = []
	for i in range(4):
		water_frames.append(TilesetGenerator.create_water_tile(i))
	# 水需要特殊处理，先用静态

	# === 建筑瓦片 ===

	# 木墙
	_add_tile(ts, source_id, "wood_wall", TilesetGenerator.create_wood_wall_tile(), Vector2i(5, 0))

	# 石墙
	_add_tile(ts, source_id, "stone_wall", TilesetGenerator.create_stone_wall_tile(), Vector2i(6, 0))

	# 屋顶（红色）
	_add_tile(ts, source_id, "roof_red", TilesetGenerator.create_roof_tile("red"), Vector2i(7, 0))

	# 屋顶（蓝色）
	_add_tile(ts, source_id, "roof_blue", TilesetGenerator.create_roof_tile("blue"), Vector2i(8, 0))

	# 墙壁
	_add_tile(ts, source_id, "wall", TilesetGenerator.create_wall_tile(), Vector2i(9, 0))

	# 门
	_add_tile(ts, source_id, "door", TilesetGenerator.create_door_tile(), Vector2i(10, 0))

	# 窗户
	_add_tile(ts, source_id, "window", TilesetGenerator.create_window_tile(), Vector2i(11, 0))

	# === 装饰瓦片 ===

	# 树木
	_add_tile(ts, source_id, "tree", TilesetGenerator.create_tree_tile(), Vector2i(0, 1))

	# 花朵
	_add_tile(ts, source_id, "flower_red", TilesetGenerator.create_flower_tile("red"), Vector2i(1, 1))
	_add_tile(ts, source_id, "flower_yellow", TilesetGenerator.create_flower_tile("yellow"), Vector2i(2, 1))
	_add_tile(ts, source_id, "flower_purple", TilesetGenerator.create_flower_tile("purple"), Vector2i(3, 1))
	_add_tile(ts, source_id, "flower_blue", TilesetGenerator.create_flower_tile("blue"), Vector2i(4, 1))

	# 栅栏
	_add_tile(ts, source_id, "fence", TilesetGenerator.create_fence_tile(), Vector2i(5, 1))

	# 设置物理层
	_setup_physics_layers(ts)

	# 设置地形
	_setup_terrain(ts)

	return ts

func _add_tile(ts: TileSet, source_id: int, tile_name: String, image: Image, atlas_coords: Vector2i):
	# 查找或创建图集源
	var source: TileSetAtlasSource
	if ts.get_source_count() > 0:
		source = ts.get_source(0) as TileSetAtlasSource
	else:
		source = TileSetAtlasSource.new()
		source.texture_region_size = Vector2i(16, 16)
		ts.add_source(source, 0)

	# 创建纹理
	var texture = ImageTexture.create_from_image(image)

	# 如果是第一个瓦片，设置纹理
	if source.texture == null:
		source.texture = texture
		source.texture_region_size = Vector2i(16, 16)

	# 创建瓦片数据
	var tile_data = source.create_tile(atlas_coords)
	var data = source.get_tile_data(atlas_coords, 0)

	# 设置瓦片名称
	data.set_custom_data("tile_name", tile_name)

func _setup_physics_layers(ts: TileSet):
	# 添加物理层
	ts.add_physics_layer(0)  # 地面层
	ts.add_physics_layer(1)  # 碰撞层

func _setup_terrain(ts: TileSet):
	# 添加地形集
	var terrain_set = TileSet.TerrainSet.new()
	terrain_set.mode = TileSet.TERRAIN_SET_MATCH_CORNERS_AND_SIDES

	# 草地地形
	var grass_terrain = TileSet.Terrain.new()
	grass_terrain.name = "Grass"
	grass_terrain.color = Color(0.3, 0.7, 0.3)
	terrain_set.terrains.append(grass_terrain)

	# 泥土地形
	var dirt_terrain = TileSet.Terrain.new()
	dirt_terrain.name = "Dirt"
	dirt_terrain.color = Color(0.5, 0.4, 0.3)
	terrain_set.terrains.append(dirt_terrain)

	# 水地形
	var water_terrain = TileSet.Terrain.new()
	water_terrain.name = "Water"
	water_terrain.color = Color(0.3, 0.5, 0.8)
	terrain_set.terrains.append(water_terrain)

	ts.add_terrain_set(terrain_set)
