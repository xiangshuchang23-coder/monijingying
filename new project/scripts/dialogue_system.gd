extends Node

# 对话系统
var current_npc = ""
var current_dialogue = []
var dialogue_index = 0
var is_dialogue_active = false

signal dialogue_started(npc_name)
signal dialogue_ended()
signal dialogue_line(npc_name, text)

# NPC对话数据
var npc_dialogues = {
	"村长": {
		"greeting": [
			"欢迎来到我们的小镇！",
			"我是这里的村长，有什么需要帮忙的吗？"
		],
		"quest": [
			"听说你有一块农场，试着种点东西吧！",
			"春天适合种萝卜，夏天可以种西红柿。"
		],
		"gift": [
			"哦？这是给我的吗？太感谢了！",
			"你真是个善良的人。"
		]
	},
	"农夫": {
		"greeting": [
			"嘿！新来的农场主！",
			"种地可是个辛苦活，但收获的时候很开心。"
		],
		"tips": [
			"记得每天给作物浇水，不然会枯萎的。",
			"不同季节适合种不同的作物。"
		]
	},
	"商人": {
		"greeting": [
			"欢迎光临！看看我的商品吧！",
			"今天有新鲜的种子和工具。"
		],
		"shop": [
			"萝卜种子 - 20金币",
			"西红柿种子 - 35金币",
			"浇水壶 - 100金币"
		]
	}
}

func start_dialogue(npc_name: String, dialogue_type: String = "greeting"):
	if npc_name in npc_dialogues:
		current_npc = npc_name
		var npc_data = npc_dialogues[npc_name]
		if dialogue_type in npc_data:
			current_dialogue = npc_data[dialogue_type]
		else:
			current_dialogue = npc_data["greeting"]
		dialogue_index = 0
		is_dialogue_active = true
		emit_signal("dialogue_started", npc_name)
		show_next_line()

func show_next_line():
	if dialogue_index < current_dialogue.size():
		var text = current_dialogue[dialogue_index]
		emit_signal("dialogue_line", current_npc, text)
		dialogue_index += 1
	else:
		end_dialogue()

func end_dialogue():
	is_dialogue_active = false
	current_npc = ""
	current_dialogue = []
	dialogue_index = 0
	emit_signal("dialogue_ended")

func advance_dialogue():
	if is_dialogue_active:
		show_next_line()
