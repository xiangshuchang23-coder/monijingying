extends Node

# 玩家精灵初始化 - 在运行时为玩家添加像素风格精灵

func _ready():
	await get_tree().process_frame
	await get_tree().process_frame
	_setup_player_sprites(get_tree().current_scene)

func _setup_player_sprites(root: Node):
	if root == null:
		return
	_process_node(root)

func _process_node(node: Node):
	# 检查是否是玩家节点
	if node is CharacterBody2D and node.is_in_group("player"):
		_setup_single_player(node)

	# 递归处理子节点
	for child in node.get_children():
		_process_node(child)

func _setup_single_player(player: CharacterBody2D):
	# 查找或创建 AnimatedSprite2D
	var anim_sprite = player.get_node_or_null("AnimatedSprite2D")
	if anim_sprite == null:
		anim_sprite = AnimatedSprite2D.new()
		anim_sprite.name = "AnimatedSprite2D"
		player.add_child(anim_sprite)

	# 创建 SpriteFrames
	var frames = SpriteFrames.new()

	# 创建各个方向的动画
	var directions = ["down", "up", "left", "right"]
	for dir in directions:
		var anim_name = "idle_" + dir
		frames.add_animation(anim_name)
		frames.set_animation_speed(anim_name, 2)
		frames.add_frame(anim_name, _create_player_texture(dir, 0))

		anim_name = "walk_" + dir
		frames.add_animation(anim_name)
		frames.set_animation_speed(anim_name, 8)
		frames.add_frame(anim_name, _create_player_texture(dir, 0))
		frames.add_frame(anim_name, _create_player_texture(dir, 1))

	anim_sprite.sprite_frames = frames
	anim_sprite.play("idle_down")

func _create_player_texture(direction: String, frame: int) -> ImageTexture:
	var image = Image.create(16, 16, false, Image.FORMAT_RGBA8)
	image.fill(Color(0, 0, 0, 0))

	var cx = 8
	var cy = 8

	# 颜色定义
	var hair = Color(0.4, 0.25, 0.12)
	var skin = Color(0.9, 0.75, 0.6)
	var shirt = Color(0.3, 0.5, 0.8)
	var pants = Color(0.45, 0.35, 0.25)

	# 头部
	for x in range(cx - 2, cx + 2):
		for y in range(2, 6):
			image.set_pixel(x, y, skin)

	# 头发
	for x in range(cx - 3, cx + 3):
		image.set_pixel(x, 1, hair)
		image.set_pixel(x, 2, hair)

	# 眼睛（根据方向）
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
			image.set_pixel(x, y, shirt)

	# 腿（带动画）
	var leg_offset = 1 if frame == 1 else 0
	for x in range(cx - 2, cx):
		for y in range(10, 14):
			image.set_pixel(x, y + leg_offset, pants)
	for x in range(cx, cx + 2):
		for y in range(10, 14):
			image.set_pixel(x, y - leg_offset, pants)

	return ImageTexture.create_from_image(image)
