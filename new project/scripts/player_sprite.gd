extends AnimatedSprite2D

# 玩家精灵图生成器（占位符）
var sprite_size = Vector2(16, 16)
var is_ready = false

func _ready():
	# 创建占位符动画
	_setup_animations()
	is_ready = true

func _setup_animations():
	# 创建精灵帧资源
	var frames = SpriteFrames.new()

	# 添加所有动画
	_add_animation(frames, "idle_down", [Color(0.2, 0.6, 0.8)], 1)
	_add_animation(frames, "idle_up", [Color(0.3, 0.7, 0.9)], 1)
	_add_animation(frames, "idle_left", [Color(0.4, 0.8, 1.0)], 1)
	_add_animation(frames, "idle_right", [Color(0.5, 0.9, 1.0)], 1)
	_add_animation(frames, "walk_down", [Color(0.2, 0.6, 0.8), Color(0.3, 0.7, 0.9)], 8)
	_add_animation(frames, "walk_up", [Color(0.3, 0.7, 0.9), Color(0.4, 0.8, 1.0)], 8)
	_add_animation(frames, "walk_left", [Color(0.4, 0.8, 1.0), Color(0.5, 0.9, 1.0)], 8)
	_add_animation(frames, "walk_right", [Color(0.5, 0.9, 1.0), Color(0.6, 1.0, 1.0)], 8)
	_add_animation(frames, "use_tool", [Color(0.8, 0.4, 0.2), Color(0.9, 0.5, 0.3)], 4)

	# 设置精灵帧并播放默认动画
	sprite_frames = frames
	play("idle_down")

func _add_animation(frames: SpriteFrames, anim_name: String, colors: Array, speed: int):
	frames.add_animation(anim_name)
	frames.set_animation_speed(anim_name, speed)
	for color in colors:
		frames.add_frame(anim_name, _create_placeholder_texture(color))

func _create_placeholder_texture(color: Color) -> ImageTexture:
	var image = Image.create(int(sprite_size.x), int(sprite_size.y), false, Image.FORMAT_RGBA8)
	image.fill(color)

	# 添加简单的角色轮廓
	var outline = Color(0.1, 0.1, 0.1)
	# 头部
	for x in range(4, 12):
		for y in range(2, 6):
			image.set_pixel(x, y, outline)
	# 身体
	for x in range(5, 11):
		for y in range(6, 12):
			image.set_pixel(x, y, outline)
	# 腿
	for x in range(5, 8):
		for y in range(12, 14):
			image.set_pixel(x, y, outline)
	for x in range(8, 11):
		for y in range(12, 14):
			image.set_pixel(x, y, outline)

	return ImageTexture.create_from_image(image)

func is_animation_ready() -> bool:
	return is_ready
