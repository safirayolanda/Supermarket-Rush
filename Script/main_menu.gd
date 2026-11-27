
extends Control

@onready var tombol_play = $TombolPlay
@onready var tombol_settings = $TombolSettings
@onready var sfx_button = $SFXButton

var scene_settings = preload("res://panel_settings.tscn")
var panel_settings = null

var slider_bgm = null
var slider_sfx = null


func _ready():
	tombol_play.pressed.connect(_on_start_pressed)
	tombol_settings.pressed.connect(_buka_settings)

	tombol_play.focus_mode = Control.FOCUS_ALL
	tombol_settings.focus_mode = Control.FOCUS_ALL


func _on_start_pressed():
	_on_sfx_button()
	await get_tree().create_timer(0.25).timeout
	get_tree().change_scene_to_file("res://intro_hari.tscn")


func _buka_settings():
	_on_sfx_button()

	if panel_settings == null:
		panel_settings = scene_settings.instantiate()
		add_child(panel_settings)

		slider_bgm = panel_settings.find_child("SliderBGM", true, false)
		slider_sfx = panel_settings.find_child("SliderSFX", true, false)

		if slider_bgm != null:
			slider_bgm.value = Pengaturan.volume_bgm
			slider_bgm.value_changed.connect(_ubah_bgm)
		else:
			push_error("SliderBGM tidak ditemukan!")

		if slider_sfx != null:
			slider_sfx.value = Pengaturan.volume_sfx
			slider_sfx.value_changed.connect(_ubah_sfx)
		else:
			push_error("SliderSFX tidak ditemukan!")

	panel_settings.show()


func _ubah_bgm(nilai):
	Pengaturan.ubah_bgm(nilai)


func _ubah_sfx(nilai):
	Pengaturan.ubah_sfx(nilai)


func _on_sfx_button():
	sfx_button.play()


func _on_tombol_play_pressed() -> void:
	pass
