extends Node

# 视觉效果改进脚本 - 为场景中的 ColorRect 应用像素纹理
# 只处理特定场景，不影响 UI

const TILE_SIZE = 16

# 纹理缓存
var texture_cache = {}

func _ready():
	# 等待场景完全加载
	await get_tree().process_frame
	await get_tree().process_frame

	# 只处理游戏场景，不处理主菜单
	var scene_name = get_tree().current_scene.name
	if scene_name == "MainMenu" or scene_name == "PauseMenu":
		return

	# 改进当前场景的视觉效果
	improve_scene(get_tree().current_scene)

func improve_scene(root: Node):
	if root == null:
		return
	_improve_node(root)

func _improve_node(node: Node):
	# 跳过 UI 节点
	if node is CanvasLayer or node is Control:
		return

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

	# 跳过 UI 相关节点
	if _is_ui_node(node_name, parent_name):
		return

	# 获取纹理
	var texture = _get_texture_for_node(node_name, parent_name)
	if texture:
		# 创建 TextureRect 替换 ColorRect
		var tex_rect = TextureRect.new()
		tex_rect.texture = texture
		tex_rect.stretch_mode = TextureRect.STRETCH_TILE
		tex_rect.custom_minimum_size = rect.size
		tex_rect.size = rect.size
		tex_rect.position = rect.position
		tex_rect.z_index = rect.z_index

		# 将 TextureRect 添加到父节点
		var parent = rect.get_parent()
		if parent:
			parent.add_child(tex_rect)
			# 隐藏原始 ColorRect
			rect.visible = false

func _is_ui_node(node_name: String, parent_name: String) -> bool:
	# 跳过 UI 相关节点
	var ui_keywords = ["background", "panel", "button", "label", "vbox", "hbox", "title", "info", "dialogue", "shop", "inventory", "menu"]
	for keyword in ui_keywords:
		if keyword in node_name or keyword in parent_name:
			return true
	return false

func _get_texture_for_node(node_name: String, parent_name: String) -> ImageTexture:
	# 地面纹理 - 只匹配明确的地面节点
	if node_name == "grass" or node_name == "grass1" or node_name == "grass2" or node_name == "grass3":
		return _get_or_create("grass", TilesetGenerator.create_grass_tile)
	elif node_name == "grassdetail1" or node_name == "grassdetail2":
		return _get_or_create("grass_dark", TilesetGenerator.create_grass_dark_tile)
	elif node_name == "ground":
		return _get_or_create("grass", TilesetGenerator.create_grass_tile)
	elif node_name == "path" or "path_" in node_name:
		return _get_or_create("path", TilesetGenerator.create_path_tile)
	elif node_name == "dirt":
		return _get_or_create("dirt", TilesetGenerator.create_dirt_tile)
	elif node_name == "plaza" or node_name == "plazacenter":
		return _get_or_create("path", TilesetGenerator.create_path_tile)

	# 水
	elif node_name == "water" or node_name == "wellwater" or node_name == "fountainwater":
		return _get_or_create("water", func(): return TilesetGenerator.create_water_tile(0))

	# 建筑 - 商店
	elif "shop" in parent_name:
		if "roof" in node_name:
			return _get_or_create("roof_red", func(): return TilesetGenerator.create_roof_tile("red"))
		elif "door" in node_name:
			return _get_or_create("door", TilesetGenerator.create_door_tile)
		elif "window" in node_name:
			return _get_or_create("window", TilesetGenerator.create_window_tile)
		elif node_name == "shop":
			return _get_or_create("wall", TilesetGenerator.create_wall_tile)

	# 建筑 - 民居
	elif "house" in parent_name:
		if "roof" in node_name:
			return _get_or_create("roof_red", func(): return TilesetGenerator.create_roof_tile("red"))
		elif "door" in node_name:
			return _get_or_create("door", TilesetGenerator.create_door_tile)
		elif "window" in node_name:
			return _get_or_create("window", TilesetGenerator.create_window_tile)
		elif "house" in node_name:
			return _get_or_create("wall", TilesetGenerator.create_wall_tile)

	# 建筑 - 酒馆
	elif "tavern" in parent_name:
		if "roof" in node_name:
			return _get_or_create("roof_blue", func(): return TilesetGenerator.create_roof_tile("blue"))
		elif "door" in node_name:
			return _get_or_create("door", TilesetGenerator.create_door_tile)
		elif "sign" in node_name:
			return _get_or_create("wood", TilesetGenerator.create_wood_wall_tile)
		elif "tavern" in node_name:
			return _get_or_create("stone_wall", TilesetGenerator.create_stone_wall_tile)

	# 建筑 - 谷仓
	elif "barn" in parent_name:
		if "roof" in node_name:
			return _get_or_create("roof_red", func(): return TilesetGenerator.create_roof_tile("red"))
		elif "door" in node_name:
			return _get_or_create("door", TilesetGenerator.create_door_tile)
		elif "barn" in node_name:
			return _get_or_create("wood_wall", TilesetGenerator.create_wood_wall_tile)

	# 栅栏
	elif "fence" in node_name:
		return _get_or_create("fence", TilesetGenerator.create_fence_tile)

	# 树木
	elif "tree" in node_name:
		if "trunk" in node_name:
			return _get_or_create("trunk", TilesetGenerator.create_wood_wall_tile)
		else:
			return _get_or_create("tree", TilesetGenerator.create_tree_tile)

	# 花朵
	elif "flower" in node_name:
		var color = "red"
		if "1" in node_name: color = "red"
		elif "2" in node_name: color = "yellow"
		elif "3" in node_name: color = "purple"
		elif "4" in node_name: color = "blue"
		return _get_or_create("flower_" + color, func(): return TilesetGenerator.create_flower_tile(color))

	# 耕地
	elif "plot" in parent_name:
		return _get_or_create("farmland", TilesetGenerator.create_farmland_tile)

	# 出口区域
	elif "exit" in parent_name and "sprite" in node_name:
		return _get_or_create("path", TilesetGenerator.create_path_tile)

	# NPC
	elif "villager" in parent_name:
		if "head" in node_name:
			return _get_or_create("skin", func(): return _create_skin_tile())
		elif "sprite" in node_name:
			return _get_or_create("npc", func(): return TilesetGenerator.create_npc_sprite("brown", "red"))

	# 喷泉底座
	elif "fountain" in parent_name and "base" in node_name:
		return _get_or_create("stone", TilesetGenerator.create_stone_wall_tile)

	# 井
	elif "well" in parent_name:
		if "water" in node_name:
			return _get_or_create("water", func(): return TilesetGenerator.create_water_tile(0))
		elif "well" in node_name:
			return _get_or_create("stone", TilesetGenerator.create_stone_wall_tile)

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
