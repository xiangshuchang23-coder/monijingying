# 项目状态文档

## 当前版本：v0.8

---

## 已完成 (v0.8)

### 像素精灵系统
- [x] **瓦片图片生成** - 游戏启动时自动生成 33 张瓦片图片到 assets/tilesets/
- [x] **场景视觉改进** - improve_visuals.gd 将 ColorRect 替换为 TextureRect + 像素纹理
- [x] **NPC 精灵动画** - npc_sprite_setup.gd 为 NPC 创建 AnimatedSprite2D
- [x] **玩家精灵动画** - player_sprite_setup.gd 为玩家创建 AnimatedSprite2D

### 生成的瓦片图片
```
assets/tilesets/
├── 地面：grass.png, grass_dark.png, dirt.png, farmland.png, path.png
├── 建筑：wood_wall.png, stone_wall.png, roof_red.png, roof_blue.png, wall.png, door.png, window.png
├── 装饰：tree.png, fence.png, flower_red/yellow/purple/blue.png
├── 水：water_0~3.png（动画帧）
├── 玩家：player_down/up/left_right_0/1.png
└── NPC：villager1.png, villager2.png, merchant.png
```

---

## 已完成 (v0.7)

### 全屏与摄像机
- [x] **全屏模式** - 1920x1080, window/size/mode=3
- [x] **摄像机跟随** - camera_follow.gd 平滑跟随玩家

### 暂停菜单
- [x] **ESC 暂停菜单** - pause_menu.gd / pause_menu.tscn
- [x] **菜单选项** - 继续/设置/返回主菜单/退出

### 出口提示
- [x] **出口区域提示** - exit_zone.gd 显示"按 E 返回城镇"
- [x] **闪烁效果** - 提示文字有闪烁动画

---

## 阻塞项（已解决）

| 问题 | 原因 | 解决方案 | 状态 |
|------|------|----------|------|
| 农场卡死 | Camera2D 不跟随 | camera_follow.gd | ✅ |
| ESC 无菜单 | 无暂停系统 | pause_menu | ✅ |
| 出口不明显 | 无提示 | exit_zone 提示文字 | ✅ |
| 画面太粗糙 | 纯色 ColorRect | 像素纹理系统 | ✅ |
| 脚本解析错误 | 已弃用 API | 删除 broken 脚本 | ✅ |

---

## 当前文件清单

### autoload（游戏启动时自动运行）
```
GameData            - 游戏数据管理
TileGenerator       - 瓦片图片生成
VisualImprover      - 场景视觉改进
NPCSpriteSetup      - NPC 精灵初始化
PlayerSpriteSetup   - 玩家精灵初始化
```

### scripts/
```
# 核心系统
autoload/game_data.gd
main_menu.gd
player.gd
game_manager.gd
dialogue_system.gd
shop_system.gd
planting_system.gd
crafting_system.gd
audio_manager.gd
ui_manager.gd
save_system.gd
scene_transition.gd

# 场景脚本
npc.gd
farm_plot.gd
interaction_zone.gd
exit_zone.gd

# 视觉系统
camera_follow.gd
pause_menu.gd
tileset_generator.gd
generate_tiles.gd
improve_visuals.gd
npc_sprite_setup.gd
player_sprite_setup.gd
player_sprite.gd
```

---

## 待完成

### 高优先级
- [ ] 运行游戏验证像素精灵效果
- [ ] 用 Piskel 创建更精美的自定义精灵

### 中优先级
- [ ] TileMapLayer 地图编辑
- [ ] 音频资源
- [ ] 制作界面

### 低优先级
- [ ] 存档系统测试
- [ ] 多季节作物系统

---

*更新日期：2026-08-03*
