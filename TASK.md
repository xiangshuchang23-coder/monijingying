# 任务文档 - 像素农场物语

## 项目目标
开发一款类星露谷物语风格的单机像素风模拟经营游戏，使用 Godot 4.7 引擎。

## 当前任务：v0.4/v0.5 修复

### 目标
修复游戏无法运行的致命问题。

### 问题描述
1. 点击主菜单"新游戏"按钮无反应
2. 商店.svg UID 警告
3. 窗口太小

### 根本原因
**main_menu.tscn 中脚本未附加到节点**：
```
# 修复前（缺少 script = ExtResource("1")）
[node name="MainMenu" type="Control"]

# 修复后
[node name="MainMenu" type="Control"]
script = ExtResource("1")
```

### 验收标准
1. 点击"新游戏"能进入游戏 ✅
2. 无 UID 警告 ✅
3. 窗口大小合适 ✅

---

*v0.5 修复日期：2026-08-03*
