# 音频资源目录

## 目录结构

```
audio/
├── bgm/           # 背景音乐
│   ├── town.ogg   # 城镇背景音乐
│   ├── farm.ogg   # 农场背景音乐
│   ├── spring.ogg # 春季背景音乐
│   ├── summer.ogg # 夏季背景音乐
│   ├── autumn.ogg # 秋季背景音乐
│   └── winter.ogg # 冬季背景音乐
└── sfx/           # 音效
    ├── hoe.wav    # 锄头音效
    ├── water.wav  # 浇水音效
    ├── harvest.wav # 收获音效
    ├── plant.wav  # 种植音效
    ├── buy.wav    # 购买音效
    ├── walk.wav   # 行走音效
    ├── menu.wav   # 菜单切换音效
    └── talk.wav   # 对话音效
```

## 音频规格

### 背景音乐 (BGM)
- **格式**: OGG Vorbis（推荐）或 WAV
- **采样率**: 44100 Hz
- **声道**: 立体声
- **时长**: 2-3 分钟循环
- **音量**: 建议 -12dB 到 -6dB

### 音效 (SFX)
- **格式**: WAV（推荐）或 OGG
- **采样率**: 44100 Hz
- **声道**: 单声道或立体声
- **时长**: 0.5-2 秒
- **音量**: 建议 -6dB 到 0dB

## 如何添加音频文件

1. 将音频文件放入对应目录
2. 打开 `scripts/audio_manager.gd`
3. 更新路径映射：

```gdscript
var bgm_paths = {
    "town": "res://assets/audio/bgm/town.ogg",
    "farm": "res://assets/audio/bgm/farm.ogg",
    # ...
}

var sfx_paths = {
    "hoe": "res://assets/audio/sfx/hoe.wav",
    "water": "res://assets/audio/sfx/water.wav",
    # ...
}
```

## 如何在游戏中触发音效

在需要播放音效的脚本中：

```gdscript
var audio_manager = get_node_or_null("/root/Main/AudioManager")
if audio_manager:
    audio_manager.play_sfx("hoe")  # 播放锄头音效
    audio_manager.play_bgm("town") # 播放城镇背景音乐
```

## 免费音频资源

### 音效
1. **Freesound** - https://freesound.org
2. **Kenney** - https://kenney.nl/assets
3. **OpenGameArt** - https://opengameart.org

### 背景音乐
1. **Incompetech** - https://incompetech.com
2. **OpenGameArt** - https://opengameart.org
3. **YouTube Audio Library** - 免费背景音乐

## 注意事项

- 文件名使用英文，避免中文
- 背景音乐选择循环友好的曲目
- 音效不要太大，保持轻量
- 测试时注意音量平衡
