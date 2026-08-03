extends Camera2D

# 摄像机跟随脚本

@export var follow_speed: float = 5.0
@export var target_path: NodePath

var target: Node2D

func _ready():
	# 如果没有指定目标，自动查找玩家
	if target_path:
		target = get_node(target_path)
	else:
		target = get_tree().get_first_node_in_group("player")

func _physics_process(delta):
	if target:
		# 平滑跟随玩家
		global_position = global_position.lerp(target.global_position, follow_speed * delta)
