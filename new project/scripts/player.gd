extends CharacterBody2D

# 移动速度
const SPEED = 200.0

# 动画状态
enum State { IDLE, WALK, USE_TOOL }
var current_state = State.IDLE
var facing_direction = Vector2.DOWN

# 交互相关
var nearby_building = null
var nearby_npc = null

@onready var animated_sprite = $AnimatedSprite2D

signal interacted_with_building(building_name)
signal interacted_with_npc(npc_name)

func _ready():
	# 从 GameData 恢复位置
	position = GameData.player_position
	# 延迟播放初始动画，确保精灵系统初始化完成
	call_deferred("_play_initial_animation")

func _play_initial_animation():
	if animated_sprite and animated_sprite.sprite_frames:
		animated_sprite.play("idle_down")

func _physics_process(_delta):
	# 获取输入方向
	var input_direction = Vector2.ZERO
	input_direction.x = Input.get_axis("move_left", "move_right")
	input_direction.y = Input.get_axis("move_up", "move_down")

	# 归一化防止斜向移动加速
	if input_direction.length() > 0:
		input_direction = input_direction.normalized()

	# 设置速度
	velocity = input_direction * SPEED

	# 更新动画状态
	if current_state != State.USE_TOOL:
		if input_direction.length() > 0:
			current_state = State.WALK
			facing_direction = input_direction
			_update_animation()
		else:
			current_state = State.IDLE
			_update_animation()

	# 移动
	move_and_slide()

	# 保存位置到 GameData
	GameData.player_position = position

func _input(event):
	if event.is_action_pressed("interact"):
		if nearby_building:
			_interact_with_building()
		elif nearby_npc:
			_interact_with_npc()

func _update_animation():
	if not animated_sprite or not animated_sprite.sprite_frames:
		return

	var anim_name = ""
	match current_state:
		State.IDLE:
			if abs(facing_direction.x) > abs(facing_direction.y):
				anim_name = "idle_right" if facing_direction.x > 0 else "idle_left"
			else:
				anim_name = "idle_down" if facing_direction.y > 0 else "idle_up"
		State.WALK:
			if abs(facing_direction.x) > abs(facing_direction.y):
				anim_name = "walk_right" if facing_direction.x > 0 else "walk_left"
			else:
				anim_name = "walk_down" if facing_direction.y > 0 else "walk_up"
		State.USE_TOOL:
			anim_name = "use_tool"

	if anim_name != "" and animated_sprite.sprite_frames.has_animation(anim_name):
		animated_sprite.play(anim_name)

func _interact_with_building():
	match nearby_building:
		"商店":
			var shop_system = get_node_or_null("/root/Main/ShopSystem")
			if shop_system and shop_system.has_method("open_shop"):
				shop_system.open_shop()
			else:
				print("商店系统未就绪")
		"农场":
			var scene_transition = get_node_or_null("/root/Main/SceneTransition")
			if scene_transition and scene_transition.has_method("change_scene"):
				scene_transition.change_scene("farm")
			else:
				# 直接切换到农场场景
				get_tree().change_scene_to_file("res://scenes/farm.tscn")
		_:
			pass
	emit_signal("interacted_with_building", nearby_building)

func _interact_with_npc():
	var dialogue_system = get_node_or_null("/root/Main/DialogueSystem")
	if dialogue_system:
		dialogue_system.start_dialogue(nearby_npc)
	emit_signal("interacted_with_npc", nearby_npc)

func _on_interaction_zone_body_entered(body, building_name):
	if body == self:
		nearby_building = building_name

func _on_interaction_zone_body_exited(body, building_name):
	if body == self:
		if nearby_building == building_name:
			nearby_building = null

func _on_npc_area_entered(area, npc_name):
	if area.is_in_group("npc"):
		nearby_npc = npc_name

func _on_npc_area_exited(area, npc_name):
	if area.is_in_group("npc"):
		if nearby_npc == npc_name:
			nearby_npc = null
