extends Area2D

# NPC属性
@export var npc_name: String = "村民"
@export var npc_role: String = "普通村民"
@export var dialogue_type: String = "greeting"

# NPC状态
var is_talking = false
var player_nearby = false

# NPC日程表
var schedule = {
	"morning": Vector2(300, 200),  # 早上位置
	"afternoon": Vector2(400, 300),  # 下午位置
	"evening": Vector2(250, 400),  # 晚上位置
}

signal npc_interacted(npc_name)

func _ready():
	# 添加到NPC组
	add_to_group("npc")

func _on_body_entered(body):
	if body.is_in_group("player"):
		player_nearby = true

func _on_body_exited(body):
	if body.is_in_group("player"):
		player_nearby = false

func _input_event(_viewport, event, _shape_idx):
	if event.is_action_pressed("interact") and player_nearby:
		interact()

func interact():
	if not is_talking:
		is_talking = true
		emit_signal("npc_interacted", npc_name)
		# 对话系统会处理后续逻辑

func update_position(current_time: float):
	# 根据时间更新NPC位置
	if current_time < 12.0:
		position = schedule["morning"]
	elif current_time < 18.0:
		position = schedule["afternoon"]
	else:
		position = schedule["evening"]

func get_npc_info() -> Dictionary:
	return {
		"name": npc_name,
		"role": npc_role,
		"dialogue_type": dialogue_type
	}
