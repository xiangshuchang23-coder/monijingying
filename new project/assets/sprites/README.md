# 精灵图资源目录

## 目录结构

```
sprites/
├── player/          # 玩家角色精灵
│   ├── idle_down.png
│   ├── idle_up.png
│   ├── idle_left.png
│   ├── idle_right.png
│   ├── walk_down.png
│   ├── walk_up.png
│   ├── walk_left.png
│   ├── walk_right.png
│   └── use_tool.png
├── npc/             # NPC精灵
│   ├── villager.png
│   ├── farmer.png
│   └── merchant.png
├── crops/           # 农作物精灵
│   ├── radish/      # 萝卜各阶段
│   │   ├── seed.png
│   │   ├── sprout.png
│   │   ├── growing.png
│   │   ├── mature.png
│   │   └── harvest.png
│   ├── tomato/      # 西红柿各阶段
│   └── pumpkin/     # 南瓜各阶段
├── buildings/       # 建筑精灵
│   ├── shop.png
│   ├── house.png
│   ├── farm.png
│   └── tavern.png
└── ui/              # UI元素
    ├── icons/       # 物品图标
    └── panels/      # 面板背景
```

## 精灵图规格

### 玩家角色
- **尺寸**: 16x16 像素（推荐）或 32x32 像素
- **格式**: PNG（支持透明度）
- **动画帧**: 每个方向 4 帧
- **命名**: `{动作}_{方向}_{帧号}.png`
  - 示例: `walk_down_01.png`, `walk_down_02.png`

### NPC
- **尺寸**: 16x16 或 32x32 像素
- **格式**: PNG
- **包含**: 待机、对话表情

### 农作物
- **尺寸**: 16x16 像素
- **格式**: PNG
- **阶段**: 种子、幼苗、生长、成熟、可收获

### 建筑
- **尺寸**: 32x32 或 64x64 像素
- **格式**: PNG

## 如何替换占位符

### 1. 玩家精灵
将精灵图放入 `player/` 目录后，修改 `scripts/player_sprite.gd`：

```gdscript
func _setup_animations():
    var frames = SpriteFrames.new()

    # 加载外部图片
    var walk_down = load("res://assets/sprites/player/walk_down.png")
    # ... 添加动画帧

    sprite_frames = frames
```

### 2. NPC精灵
将精灵图放入 `npc/` 目录后，在 Godot 编辑器中：
1. 打开 `scenes/town_map.tscn`
2. 选择 NPC 节点（如 Villager1）
3. 将 ColorRect 替换为 Sprite2D
4. 拖入对应的纹理文件

### 3. 农作物精灵
将精灵图放入对应目录后，修改 `scripts/farm_plot.gd` 的 `update_visual()` 方法。

## 免费像素美术资源

1. **Kenney** - https://kenney.nl/assets
2. **OpenGameArt** - https://opengameart.org
3. **itch.io** - https://itch.io/game-assets/free/tag-pixel-art

## 注意事项

- 文件名使用英文，避免中文
- 保持一致的像素风格
- 使用调色板限制颜色数量（16-32色）
