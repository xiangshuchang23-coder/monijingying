extends Node

# 场景纹理管理器 - 为场景中的 ColorRect 应用像素纹理

static var texture_cache = {}

# 获取或创建纹理
static func get_texture(key: String, creator: Callable) -> ImageTexture:
	if key in texture_cache:
		return texture_cache[key]
	var image = creator.call()
	var texture = ImageTexture.create_from_image(image)
	texture_cache[key] = texture
	return texture

# 为场景中的所有 ColorRect 应用纹理
static func apply_textures_to_scene(root: Node):
	_apply_to_children(root)

static func _apply_to_children(node: Node):
	for child in node.get_children():
		if child is ColorRect:
			_apply_texture_to_rect(child)
		if child.get_child_count() > 0:
			_apply_to_children(child)

static func _apply_texture_to_rect(rect: ColorRect):
	var name = rect.name.to_lower()
	var parent_name = ""
	if rect.get_parent():
		parent_name = rect.get_parent().name.to_lower()

	# 根据节点名称推断纹理类型
	if "grass" in name:
		rect.color = Color(0.3, 0.65, 0.3)
		# 可以添加纹理覆盖
	elif "path" in name or "road" in name:
		rect.color = Color(0.68, 0.6, 0.45)
	elif "dirt" in name:
		rect.color = Color(0.5, 0.38, 0.25)
	elif "water" in name or "well" in name and "water" in name:
		rect.color = Color(0.25, 0.45, 0.75)
	elif "fence" in name:
		rect.color = Color(0.55, 0.4, 0.25)
	elif "roof" in name:
		rect.color = Color(0.7, 0.25, 0.18)
	elif "door" in name:
		rect.color = Color(0.45, 0.32, 0.18)
	elif "window" in name:
		rect.color = Color(0.6, 0.8, 1.0, 0.8)
	elif "tree" in name:
		if "trunk" in name:
			rect.color = Color(0.42, 0.3, 0.18)
		else:
			rect.color = Color(0.18, 0.48, 0.18)
	elif "flower" in name:
		rect.color = _get_flower_color(name)
	elif "shop" in parent_name:
		if "roof" in name:
			rect.color = Color(0.7, 0.3, 0.2)
		elif "door" in name or "window" in name:
			pass
		else:
			rect.color = Color(0.8, 0.4, 0.3)
	elif "house" in parent_name:
		if "roof" in name:
			rect.color = Color(0.75, 0.55, 0.45)
		else:
			rect.color = Color(0.85, 0.65, 0.55)
	elif "tavern" in parent_name:
		if "roof" in name:
			rect.color = Color(0.5, 0.5, 0.7)
		else:
			rect.color = Color(0.6, 0.6, 0.8)
	elif "barn" in parent_name:
		rect.color = Color(0.7, 0.3, 0.2)
	elif "plot" in parent_name:
		rect.color = Color(0.42, 0.3, 0.18)
	elif "exit" in name or "sprite" in name and "exit" in parent_name:
		rect.color = Color(0.8, 0.6, 0.2)
	elif "player" in parent_name:
		rect.color = Color(0.3, 0.5, 0.8)
	elif "npc" in parent_name or "villager" in parent_name:
		if "head" in name:
			rect.color = Color(0.95, 0.8, 0.6)
		else:
			rect.color = _get_npc_color(parent_name)

static func _get_flower_color(name: String) -> Color:
	if "1" in name:
		return Color(0.9, 0.2, 0.3)  # 红色
	elif "2" in name:
		return Color(0.95, 0.85, 0.2)  # 黄色
	elif "3" in name:
		return Color(0.7, 0.3, 0.8)  # 紫色
	elif "4" in name:
		return Color(0.3, 0.7, 0.9)  # 蓝色
	return Color(0.9, 0.2, 0.3)

static func _get_npc_color(parent_name: String) -> Color:
	if "villager1" in parent_name or "村长" in parent_name:
		return Color(0.9, 0.7, 0.5)
	elif "villager2" in parent_name or "农夫" in parent_name:
		return Color(0.7, 0.9, 0.5)
	return Color(0.8, 0.7, 0.6)
