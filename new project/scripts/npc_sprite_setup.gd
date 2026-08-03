extends Node

# NPC 精灵初始化 - 在运行时为 NPC 添加像素风格精灵

func _ready():
	await get_tree().process_frame
	await get_tree().process_frame
	_setup_npc_sprites(get_tree().current_scene)

func _setup_npc_sprites(root: Node):
	if root == null:
		return
	_process_node(root)

func _process_node(node: Node):
	# 检查是否是 NPC 节点
	if node is Area2D and node.get("npc_name"):
		_setup_single_npc(node)

	# 递归处理子节点
	for child in node.get_children():
		_process_node(child)

func _setup_single_npc(npc: Area2D):
	var npc_name = npc.get("npc_name")

	# 查找或创建 AnimatedSprite2D
	var anim_sprite = npc.get_node_or_null("AnimatedSprite2D")
	if anim_sprite == null:
		anim_sprite = AnimatedSprite2D.new()
		anim_sprite.name = "AnimatedSprite2D"
		npc.add_child(anim_sprite)

	# 创建 SpriteFrames
	var frames = SpriteFrames.new()

	# 根据 NPC 名称设置不同的外观
	var hair_color = "brown"
	var shirt_color = "red"

	match npc_name:
		"村长":
			hair_color = "brown"
			shirt_color = "red"
		"农夫":
			hair_color = "blond"
			shirt_color = "green"
		"商人":
			hair_color = "brown"
			shirt_color = "blue"

	# 创建闲置动画（2帧）
	frames.add_animation("idle")
	frames.set_animation_speed("idle", 2)
	frames.add_frame("idle", _create_npc_texture(npc_name, hair_color, shirt_color, 0))
	frames.add_frame("idle", _create_npc_texture(npc_name, hair_color, shirt_color, 1))

	anim_sprite.sprite_frames = frames
	anim_sprite.play("idle")

func _create_npc_texture(npc_name: String, hair_color: String, shirt_color: String, frame: int) -> ImageTexture:
	var image = Image.create(16, 16, false, Image.FORMAT_RGBA8)
	image.fill(Color(0, 0, 0, 0))

	var cx = 8
	var cy = 8

	# 颜色定义
	var hair = Color(0.4, 0.25, 0.12) if hair_color == "brown" else Color(0.85, 0.7, 0.4)
	var skin = Color(0.9, 0.75, 0.6)
	var shirt = Color(0.8, 0.3, 0.25)  # 默认红色
	match shirt_color:
		"red": shirt = Color(0.8, 0.3, 0.25)
		"green": shirt = Color(0.3, 0.65, 0.35)
		"blue": shirt = Color(0.3, 0.5, 0.8)

	# 头部
	for x in range(cx - 2, cx + 2):
		for y in range(2, 6):
			image.set_pixel(x, y, skin)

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

	# 腿（带动画）
	var leg_offset = 1 if frame == 1 else 0
	for x in range(cx - 2, cx):
		for y in range(10, 14):
			image.set_pixel(x, y + leg_offset, Color(0.45, 0.35, 0.25))
	for x in range(cx, cx + 2):
		for y in range(10, 14):
			image.set_pixel(x, y - leg_offset, Color(0.45, 0.35, 0.25))

	return ImageTexture.create_from_image(image)
