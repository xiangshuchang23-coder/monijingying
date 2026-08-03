extends Node

# 视觉效果改进脚本 - 为场景添加像素风格纹理

const TILE_SIZE = 16

# 纹理缓存
var texture_cache = {}

func _ready():
	# 等待一帧确保场景加载完成
	await get_tree().process_frame
	# 改进当前场景的视觉效果
	improve_scene(get_tree().current_scene)

func improve_scene(root: Node):
	# 遍历所有子节点
	_improve_node(root)

func _improve_node(node: Node):
	# 处理当前节点
	if node is ColorRect:
		_apply_texture_to_color_rect(node)

	# 递归处理子节点
	for child in node.get_children():
		_improve_node(child)

func _apply_texture_to_color_rect(rect: ColorRect):
	var node_name = rect.name.to_lower()
	var parent_name = ""
	if rect.get_parent():
		parent_name = rect.get_parent().name.to_lower()

	# 获取纹理
	var texture = _get_texture_for_node(node_name, parent_name)
	if texture:
		# 创建 Sprite2D 覆盖 ColorRect
		var sprite = Sprite2D.new()
		sprite.texture = texture
		sprite.position = rect.position + rect.size / 2
		sprite.scale = rect.size / Vector2(texture.get_width(), texture.get_height())
		sprite.z_index = rect.z_index
		rect.add_child(sprite)

		# 可选：隐藏原始 ColorRect
		# rect.visible = false

func _get_texture_for_node(node_name: String, parent_name: String) -> ImageTexture:
	# 地面纹理
	if "grass" in node_name:
		return _get_or_create("grass", TilesetGenerator.create_grass_tile)
	elif "path" in node_name:
		return _get_or_create("path", TilesetGenerator.create_path_tile)
	elif "dirt" in node_name:
		return _get_or_create("dirt", TilesetGenerator.create_dirt_tile)
	elif "plaza" in node_name:
		return _get_or_create("path", TilesetGenerator.create_path_tile)

	# 水
	elif "water" in node_name or ("well" in parent_name and "water" in node_name):
		return _get_or_create("water", func(): return TilesetGenerator.create_water_tile(0))
	elif "fountain" in node_name and "water" in node_name:
		return _get_or_create("water", func(): return TilesetGenerator.create_water_tile(0))

	# 建筑
	elif "shop" in parent_name:
		if "roof" in node_name:
			return _get_or_create("roof_red", func(): return TilesetGenerator.create_roof_tile("red"))
		elif "door" in node_name:
			return _get_or_create("door", TilesetGenerator.create_door_tile)
		elif "window" in node_name:
			return _get_or_create("window", TilesetGenerator.create_window_tile)
		else:
			return _get_or_create("wall", TilesetGenerator.create_wall_tile)

	elif "house" in parent_name:
		if "roof" in node_name:
			return _get_or_create("roof_red", func(): return TilesetGenerator.create_roof_tile("red"))
		elif "door" in node_name:
			return _get_or_create("door", TilesetGenerator.create_door_tile)
		elif "window" in node_name:
			return _get_or_create("window", TilesetGenerator.create_window_tile)
		else:
			return _get_or_create("wall", TilesetGenerator.create_wall_tile)

	elif "tavern" in parent_name:
		if "roof" in node_name:
			return _get_or_create("roof_blue", func(): return TilesetGenerator.create_roof_tile("blue"))
		elif "door" in node_name:
			return _get_or_create("door", TilesetGenerator.create_door_tile)
		else:
			return _get_or_create("stone_wall", TilesetGenerator.create_stone_wall_tile)

	elif "barn" in parent_name:
		if "roof" in node_name:
			return _get_or_create("roof_red", func(): return TilesetGenerator.create_roof_tile("red"))
		elif "door" in node_name:
			return _get_or_create("door", TilesetGenerator.create_door_tile)
		else:
			return _get_or_create("wood_wall", TilesetGenerator.create_wood_wall_tile)

	# 装饰
	elif "tree" in node_name:
		if "trunk" in node_name:
			return _get_or_create("wood", TilesetGenerator.create_wood_wall_tile)
		else:
			return _get_or_create("tree", TilesetGenerator.create_tree_tile)

	elif "flower" in node_name:
		var color = "red"
		if "1" in node_name: color = "red"
		elif "2" in node_name: color = "yellow"
		elif "3" in node_name: color = "purple"
		elif "4" in node_name: color = "blue"
		return _get_or_create("flower_" + color, func(): return TilesetGenerator.create_flower_tile(color))

	elif "fence" in node_name:
		return _get_or_create("fence", TilesetGenerator.create_fence_tile)

	# 耕地
	elif "plot" in parent_name or "sprite" in node_name and "plot" in parent_name:
		return _get_or_create("farmland", TilesetGenerator.create_farmland_tile)

	# 出口
	elif "exit" in parent_name:
		return _get_or_create("path", TilesetGenerator.create_path_tile)

	# 玩家
	elif "player" in parent_name and "sprite" in node_name:
		return _get_or_create("player_down", func(): return TilesetGenerator.create_player_sprite("down", 0))

	# NPC
	elif "villager" in parent_name or "npc" in parent_name:
		if "head" in node_name:
			return _get_or_create("skin", func(): return _create_skin_tile())
		else:
			return _get_or_create("npc", func(): return TilesetGenerator.create_npc_sprite("brown", "red"))

	return null

func _get_or_create(key: String, creator: Callable) -> ImageTexture:
	if key in texture_cache:
		return texture_cache[key]

	var image = creator.call()
	var texture = ImageTexture.create_from_image(image)
	texture_cache[key] = texture
	return texture

func _create_skin_tile() -> Image:
	var image = Image.create(TILE_SIZE, TILE_SIZE, false, Image.FORMAT_RGBA8)
	image.fill(Color(0.95, 0.8, 0.6))
	return image
