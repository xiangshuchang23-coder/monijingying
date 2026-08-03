extends Node

# 音频管理器
var bgm_player: AudioStreamPlayer
var sfx_players: Array[AudioStreamPlayer] = []

# 音量设置
var bgm_volume: float = 0.8
var sfx_volume: float = 1.0

# 音效资源路径
var sfx_paths = {
	"hoe": "res://assets/audio/sfx/hoe.wav",
	"water": "res://assets/audio/sfx/water.wav",
	"harvest": "res://assets/audio/sfx/harvest.wav",
	"plant": "res://assets/audio/sfx/plant.wav",
	"buy": "res://assets/audio/sfx/buy.wav",
	"walk": "res://assets/audio/sfx/walk.wav"
}

# 背景音乐路径
var bgm_paths = {
	"town": "res://assets/audio/bgm/town.ogg",
	"farm": "res://assets/audio/bgm/farm.ogg",
	"spring": "res://assets/audio/bgm/spring.ogg",
	"summer": "res://assets/audio/bgm/summer.ogg",
	"autumn": "res://assets/audio/bgm/autumn.ogg",
	"winter": "res://assets/audio/bgm/winter.ogg"
}

func _ready():
	# 创建背景音乐播放器
	bgm_player = AudioStreamPlayer.new()
	bgm_player.bus = "BGM"
	add_child(bgm_player)

	# 创建音效播放器池
	for i in range(5):
		var player = AudioStreamPlayer.new()
		player.bus = "SFX"
		add_child(player)
		sfx_players.append(player)

func play_bgm(bgm_name: String):
	if bgm_name in bgm_paths:
		var path = bgm_paths[bgm_name]
		if ResourceLoader.exists(path):
			bgm_player.stream = load(path)
			bgm_player.volume_db = linear_to_db(bgm_volume)
			bgm_player.play()

func stop_bgm():
	bgm_player.stop()

func play_sfx(sfx_name: String):
	if sfx_name in sfx_paths:
		var path = sfx_paths[sfx_name]
		if ResourceLoader.exists(path):
			# 找到一个空闲的音效播放器
			for player in sfx_players:
				if not player.playing:
					player.stream = load(path)
					player.volume_db = linear_to_db(sfx_volume)
					player.play()
					break

func set_bgm_volume(volume: float):
	bgm_volume = clamp(volume, 0.0, 1.0)
	bgm_player.volume_db = linear_to_db(bgm_volume)

func set_sfx_volume(volume: float):
	sfx_volume = clamp(volume, 0.0, 1.0)

func play_season_bgm(season: String):
	match season:
		"春":
			play_bgm("spring")
		"夏":
			play_bgm("summer")
		"秋":
			play_bgm("autumn")
		"冬":
			play_bgm("winter")
