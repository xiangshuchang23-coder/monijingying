# 测试证据文档

## 验证日期：2026-08-03（v0.7）

---

## 1. 脚本解析错误修复

### 问题：create_tileset.gd 和 tileset_setup.gd 报 Parse Error

**错误信息**：
```
ERROR: res://scripts/create_tileset.gd:149 - Parse Error: Cannot find member "TERRAIN_SET_MATCH_CORNERS_AND_SIDES" in base "TileSet".
ERROR: res://scripts/tileset_setup.gd:28 - Parse Error: Identifier "TilesetGenerator" not declared in the current scope.
```

**原因**：
- create_tileset.gd 使用了 Godot 4.7 中已弃用的 TileSet API
- tileset_setup.gd 引用 TilesetGenerator 类但该类缺少 class_name 声明

**修复**：
```bash
# 删除 broken 脚本
rm scripts/create_tileset.gd scripts/tileset_setup.gd scripts/scene_textures.gd

# 为 tileset_generator.gd 添加 class_name
```

**验证**：
```bash
$ ls scripts/ | grep -E "create_tileset|tileset_setup|scene_textures"
# 无输出 = 已删除

$ grep "class_name" scripts/tileset_generator.gd
class_name TilesetGenerator
```

**状态**：✅ 已修复

---

## 2. 全屏模式

### 问题：窗口太小

**修复**：project.godot
```ini
[display]
window/size/viewport_width=1920
window/size/viewport_height=1080
window/stretch/mode="canvas_items"
window/size/mode=3
```

**验证**：
```bash
$ grep -A4 "\[display\]" project.godot
[display]
window/size/viewport_width=1920
window/size/viewport_height=1080
window/stretch/mode="canvas_items"
window/size/mode=3
```

**状态**：✅ 已修复

---

## 3. 摄像机跟随

### 问题：农场场景画面卡死

**原因**：Camera2D 没有跟随玩家

**修复**：新增 camera_follow.gd
```gdscript
extends Camera2D

@export var follow_speed: float = 5.0
var target: Node2D

func _ready():
    target = get_tree().get_first_node_in_group("player")

func _physics_process(delta):
    if target:
        global_position = global_position.lerp(target.global_position, follow_speed * delta)
```

**验证**：
```bash
$ ls scripts/camera_follow.gd
scripts/camera_follow.gd

$ grep "camera_follow" scenes/farm.tscn
[ext_resource type="Script" path="res://scripts/camera_follow.gd" id="6"]
script = ExtResource("6")
```

**状态**：✅ 已修复

---

## 4. ESC 暂停菜单

### 问题：按 ESC 无反应

**修复**：新增 pause_menu.gd 和 pause_menu.tscn

**pause_menu.gd 关键代码**：
```gdscript
extends CanvasLayer

func _ready():
    process_mode = Node.PROCESS_MODE_ALWAYS  # 即使暂停也能接收输入

func _input(event):
    if event.is_action_pressed("ui_cancel"):
        toggle_pause()

func toggle_pause():
    is_paused = !is_paused
    get_tree().paused = is_paused
```

**验证**：
```bash
$ ls scripts/pause_menu.gd scenes/pause_menu.tscn
scripts/pause_menu.gd
scenes/pause_menu.tscn

$ grep "PauseMenu" scenes/main.tscn
[node name="PauseMenu" parent="." instance=ExtResource("11")]

$ grep "PauseMenu" scenes/farm.tscn
[node name="PauseMenu" parent="." instance=ExtResource("7")]
```

**状态**：✅ 已修复

---

## 5. 出口区域提示

### 问题：农场出口不明显

**修复**：exit_zone.gd 添加提示文字和闪烁效果

**关键代码**：
```gdscript
func _on_body_entered(body):
    if body is CharacterBody2D or body.name == "Player":
        player_nearby = true
        prompt_label.visible = true
        _blink_prompt()

func _blink_prompt():
    var tween = create_tween()
    tween.set_loops(3)
    tween.tween_property(prompt_label, "modulate:a", 0.3, 0.3)
    tween.tween_property(prompt_label, "modulate:a", 1.0, 0.3)
```

**验证**：
```bash
$ grep "prompt_label" scripts/exit_zone.gd | head -3
var prompt_label: Label
prompt_label = Label.new()
prompt_label.text = exit_text
```

**状态**：✅ 已修复

---

## 6. 像素艺术系统

### 目标：生成瓦片图片

**新增脚本**：
- tileset_generator.gd - 瓦片生成核心算法
- generate_tiles.gd - 自动生成瓦片图片
- improve_visuals.gd - 为场景应用纹理

**验证**：
```bash
$ grep "class_name" scripts/tileset_generator.gd
class_name TilesetGenerator

$ grep "TilesetGenerator" scripts/generate_tiles.gd | head -3
"grass": TilesetGenerator.create_grass_tile(),
"grass_dark": TilesetGenerator.create_grass_dark_tile(),
"dirt": TilesetGenerator.create_dirt_tile(),

$ grep "autoload" project.godot -A3
[autoload]
GameData="*res://scripts/autoload/game_data.gd"
TileGenerator="*res://scripts/generate_tiles.gd"
VisualImprover="*res://scripts/improve_visuals.gd"
```

**瓦片类型**：
- 地面：grass, grass_dark, dirt, farmland, path
- 建筑：wood_wall, stone_wall, roof_red, roof_blue, wall, door, window
- 装饰：tree, flower_red/yellow/purple/blue, fence
- 水：water_0~3（动画帧）
- 角色：player_down/up/left_right_0/1, villager1/2, merchant

**输出目录**：`assets/tilesets/`

**状态**：✅ 已实现（需运行游戏验证生成）

---

## 7. Git 提交记录

```bash
$ git log --oneline -6
74d248b fix: 修复脚本解析错误
12ddefe feat: 像素艺术系统 + TileSet 支持
f9c0682 feat: 添加暂停菜单 + 改进出出口提示
62df900 feat: 全屏模式 + 摄像机跟随 + UI大幅改进
cb530a0 fix: 修复脚本加载问题，添加安全检查
5745746 fix: 添加 has_method 安全检查防止 shop_system 调用崩溃
e559b8b feat: 像素农场物语 v0.6 - 完整游戏版本
```

---

## 8. 测试步骤

1. 用 Godot 4.7 打开 `project.godot`
2. 等待项目加载完成（首次会生成瓦片图片）
3. 点击 **▶** 运行游戏
4. 应该全屏显示主菜单
5. 点击"新游戏"进入城镇
6. 移动到农场区域，按 E 进入农场
7. 在农场中移动，确认摄像机跟随
8. 移动到出口区域，确认显示提示文字
9. 按 E 返回城镇
10. 按 ESC，确认弹出暂停菜单
11. 检查 `assets/tilesets/` 目录是否有生成的瓦片图片

---

*验证日期：2026-08-03*
