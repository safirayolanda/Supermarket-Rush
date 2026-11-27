extends Node

var volume_bgm: float = 100.0
var volume_sfx: float = 100.0


func ubah_bgm(nilai: float):
	volume_bgm = nilai
	var bus = AudioServer.get_bus_index("BGM")
	AudioServer.set_bus_volume_linear(bus, nilai / 100.0)


func ubah_sfx(nilai: float):
	volume_sfx = nilai
	var bus = AudioServer.get_bus_index("SFX")
	AudioServer.set_bus_volume_linear(bus, nilai / 100.0)
