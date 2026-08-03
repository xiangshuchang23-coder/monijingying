# 项目状态文档

## 当前版本：v0.7

---

## 已完成 (v0.7)

### 全屏与摄像机
- [x] **全屏模式** - project.godot 设置 1920x1080，window/size/mode=3
- [x] **摄像机跟随** - 新增 camera_follow.gd，平滑跟随玩家

### 暂停菜单
- [x] **ESC 暂停菜单** - 新增 pause_menu.gd / pause_menu.tscn
- [x] **菜单选项** - 继续游戏/设置/返回主菜单/退出游戏
- [x] **添加到场景** - main.tscn 和 farm.tscn 均包含暂停菜单

### 出口提示
- [x] **出口区域提示** - exit_zone.gd 显示"按 E 返回城镇"
- [x] **闪烁效果** - 提示文字有闪烁动画

### 像素艺术系统
- [x] **瓦片生成器** - tileset_generator.gd（class_name TilesetGenerator）
- [x] **自动瓦片生成** - generate_tiles.gd（autoload）
- [x] **视觉改进器** - improve_visuals.gd（autoload）
- [x] **Piskel 指南** - PISEL_GUIDE.md

### 脚本修复
- [x] **删除 broken 脚本** - create_tileset.gd, tileset_setup.gd, scene_textures.gd
- [x] **添加 class_name** - tileset_generator.gd 声明为 TilesetGenerator
- [x] **避免重复生成** - generate_tiles.gd 检查文件是否存在

---

## 已完成 (v0.6)

### 农场场景修复
- [x] **farm.tscn Player 脚本** - 改用 player.gd
- [x] **exit_zone.gd 场景切换** - 支持直接切换
- [x] **Player 组** - 添加到 "player" 组

### UI 改进
- [x] **农场场景** - 添加栅栏、谷仓、水井、树木、花朵
- [x] **城镇地图** - 建筑添加屋顶、门窗、NPC 添加头部
- [x] **主菜单** - 标题面板、副标题、装饰元素

---

## 阻塞项（已解决）

| 问题 | 原因 | 解决方案 | 状态 |
|------|------|----------|------|
| 农场卡死 | Camera2D 不跟随玩家 | 添加 camera_follow.gd | ✅ 已解决 |
| ESC 无菜单 | 无暂停菜单系统 | 新增 pause_menu | ✅ 已解决 |
| 出口不明显 | 无交互提示 | exit_zone 显示提示文字 | ✅ 已解决 |
| 脚本解析错误 | 使用已弃用 API | 删除 broken 脚本 | ✅ 已解决 |
| TilesetGenerator 未定义 | 缺少 class_name | 添加 class_name 声明 | ✅ 已解决 |

---

## 当前文件清单

### scenes/
```
main_menu.tscn      # 主菜单
main.tscn           # 主场景（含暂停菜单）
town_map.tscn       # 城镇地图
farm.tscn           # 农场场景（含暂停菜单）
ui.tscn             # UI界面
pause_menu.tscn     # 暂停菜单
demo_tilemap.tscn   # 瓦片地图演示
```

### scripts/
```
autoload/game_data.gd
main_menu.gd
player.gd
player_sprite.gd
game_manager.gd
dialogue_system.gd
shop_system.gd
planting_system.gd
crafting_system.gd
audio_manager.gd
ui_manager.gd
npc.gd
farm_plot.gd
scene_transition.gd
exit_zone.gd
save_system.gd
interaction_zone.gd
camera_follow.gd        # 新增：摄像机跟随
pause_menu.gd           # 新增：暂停菜单
tileset_generator.gd    # 新增：瓦片生成器
generate_tiles.gd       # 新增：自动瓦片生成
improve_visuals.gd      # 新增：视觉改进器
```

### assets/
```
tilesets/               # 瓦片图片（游戏启动时自动生成）
sprites/
audio/
```

---

## 待完成

### 高优先级
- [ ] 运行游戏验证所有功能
- [ ] 用 Piskel 创建自定义像素精灵

### 中优先级
- [ ] 添加 TileMapLayer 地图编辑
- [ ] 添加 NPC 精灵动画

### 低优先级
- [ ] 音频资源
- [ ] 制作界面

---

*更新日期：2026-08-03*
