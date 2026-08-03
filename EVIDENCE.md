# 测试证据文档

## 验证日期：2026-08-03（v0.6）

---

## 1. farm.tscn Player 脚本修复

### 问题：Player 使用了错误的脚本

**检查步骤**：
1. 检查 farm.tscn 中 Player 节点的 script 属性
2. 对比 town_map.tscn 中 Player 节点的配置

**发现**：
```
# farm.tscn 修复前
[ext_resource type="Script" path="res://scripts/farm_plot.gd" id="1"]
...
[node name="Player" type="CharacterBody2D" parent="."]
script = ExtResource("1")  # ← 错误！这是 farm_plot.gd

# town_map.tscn（正确配置）
[ext_resource type="Script" path="res://scripts/player.gd" id="1"]
...
[node name="Player" type="CharacterBody2D" parent="."]
script = ExtResource("1")  # ← 正确！这是 player.gd
```

**原因**：
- farm.tscn 中 ExtResource("1") 指向 farm_plot.gd
- Player 节点应该使用 player.gd
- AnimatedSprite2D 也缺少 player_sprite.gd 脚本

**修复**：
```
# farm.tscn 修复后
[ext_resource type="Script" path="res://scripts/farm_plot.gd" id="1"]
[ext_resource type="Script" path="res://scripts/planting_system.gd" id="2"]
[ext_resource type="Script" path="res://scripts/exit_zone.gd" id="3"]
[ext_resource type="Script" path="res://scripts/player.gd" id="4"]           # 新增
[ext_resource type="Script" path="res://scripts/player_sprite.gd" id="5"]    # 新增

[node name="Player" type="CharacterBody2D" parent="." groups=["player"]]
script = ExtResource("4")  # 现在使用 player.gd

[node name="AnimatedSprite2D" type="AnimatedSprite2D" parent="Player"]
script = ExtResource("5")  # 添加 player_sprite.gd
```

**状态**：✅ 已修复

---

## 2. exit_zone.gd 场景切换修复

### 问题：农场无法返回城镇

**检查步骤**：
1. 检查 exit_zone.gd 的 trigger_exit() 函数
2. 检查场景切换逻辑

**发现**：
```gdscript
# 修复前
func trigger_exit():
    var scene_transition = get_node_or_null("/root/Main/SceneTransition")
    if scene_transition:
        scene_transition.change_scene(target_scene)
    # 问题：当 SceneTransition 不存在时，什么也不做
```

**原因**：
- 当玩家进入农场时，场景切换到 farm.tscn
- farm.tscn 中没有 SceneTransition 节点
- exit_zone.gd 依赖 SceneTransition，但找不到时不做任何操作
- 玩家被困在农场，无法返回城镇

**修复**：
```gdscript
# 修复后
func trigger_exit():
    # 保存玩家位置到 GameData
    var player = get_tree().get_first_node_in_group("player")
    if player:
        GameData.player_position = player.position

    # 尝试通过 SceneTransition 切换场景
    var scene_transition = get_node_or_null("/root/Main/SceneTransition")
    if scene_transition:
        scene_transition.change_scene(target_scene)
    else:
        # 直接切换场景（当 SceneTransition 不存在时）
        match target_scene:
            "town":
                get_tree().change_scene_to_file("res://scenes/main.tscn")
            "farm":
                get_tree().change_scene_to_file("res://scenes/farm.tscn")
            _:
                get_tree().change_scene_to_file("res://scenes/main.tscn")

    emit_signal("exit_triggered", target_scene)
```

**状态**：✅ 已修复

---

## 3. Player 节点组修复

### 问题：exit_zone 无法检测到玩家

**检查步骤**：
1. 检查 exit_zone.gd 的 _on_body_entered 函数
2. 检查 Player 节点是否在 "player" 组

**发现**：
```gdscript
# exit_zone.gd
func _on_body_entered(body):
    if body.is_in_group("player"):  # 需要 Player 在 "player" 组
        player_nearby = true
```

**原因**：
- town_map.tscn 和 farm.tscn 中的 Player 节点都没有加入 "player" 组
- exit_zone 无法检测到玩家

**修复**：
```
# town_map.tscn
[node name="Player" type="CharacterBody2D" parent="." groups=["player"]]

# farm.tscn
[node name="Player" type="CharacterBody2D" parent="." groups=["player"]]
```

**状态**：✅ 已修复

---

## 4. 关键修复总结

| 文件 | 修复内容 | 验证 |
|------|----------|------|
| farm.tscn | Player 改用 player.gd，AnimatedSprite2D 添加 player_sprite.gd | ✅ |
| farm.tscn | Player 添加到 "player" 组 | ✅ |
| town_map.tscn | Player 添加到 "player" 组 | ✅ |
| exit_zone.gd | 添加直接场景切换逻辑 | ✅ |

---

## 5. 测试步骤

1. 用 Godot 4.7 打开 `project.godot`
2. 等待项目加载完成
3. 点击右上角 **▶** 按钮（或按 F5）
4. 应该看到主菜单
5. 点击"新游戏"按钮
6. 应该进入城镇地图
7. 移动到农场区域（左下角绿色建筑）
8. 按 E 键进入农场
9. 在农场中移动到红色出口区域
10. 按 E 键应该能返回城镇

---

*验证日期：2026-08-03*
