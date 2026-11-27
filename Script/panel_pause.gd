
extends Control

@onready var tombol_pause = get_parent().get_node_or_null("TombolPause")

@onready var tombol_lanjutkan = $Buku/TombolContainer/Lanjutkan
@onready var tombol_setting = $Buku/TombolContainer/Setting
@onready var tombol_keluar = $Buku/TombolContainer/Keluar

@onready var sfx_button = $"../../SFXButton"

var scene_settings = preload("res://panel_settings.tscn")
var panel_settings = null

var slider_bgm = null
var slider_sfx = null
var tombol_kembali = null


func _ready():
	process_mode = Node.PROCESS_MODE_ALWAYS
	hide()

	if tombol_pause == null:
		push_error("TombolPause tidak ditemukan di Node2D!")
		return

	tombol_pause.process_mode = Node.PROCESS_MODE_ALWAYS

	if sfx_button == null:
		push_error("SFXButton tidak ditemukan di Node2D!")
	else:
		sfx_button.process_mode = Node.PROCESS_MODE_ALWAYS

	tombol_pause.pressed.connect(_on_tombol_pause_pressed)
	tombol_lanjutkan.pressed.connect(_on_tombol_lanjutkan_pressed)
	tombol_setting.pressed.connect(_buka_settings)
	tombol_keluar.pressed.connect(_on_tombol_keluar_pressed)

	panel_settings = scene_settings.instantiate()
	add_child(panel_settings)
	panel_settings.process_mode = Node.PROCESS_MODE_ALWAYS
	panel_settings.hide()

	slider_bgm = panel_settings.find_child("SliderBGM", true, false)
	slider_sfx = panel_settings.find_child("SliderSFX", true, false)
	tombol_kembali = panel_settings.find_child("TombolKembali", true, false)

	if slider_bgm == null or slider_sfx == null or tombol_kembali == null:
		push_error("Slider atau TombolKembali tidak ditemukan!")
		return

	slider_bgm.value = Pengaturan.volume_bgm
	slider_sfx.value = Pengaturan.volume_sfx

	slider_bgm.value_changed.connect(_ubah_bgm)
	slider_sfx.value_changed.connect(_ubah_sfx)
	tombol_kembali.pressed.connect(_tutup_settings)


func _unhandled_input(event):
	if event.is_action_pressed("ui_cancel") and not event.is_echo():
		if visible:
			if panel_settings.visible:
				_tutup_settings()
			else:
				_on_tombol_lanjutkan_pressed()
		else:
			_on_tombol_pause_pressed()


func _on_tombol_pause_pressed():
	show()
	panel_settings.hide()
	get_tree().paused = true


func _on_tombol_lanjutkan_pressed():
	_on_sfx_button()
	get_tree().paused = false
	hide()


func _buka_settings():
	_on_sfx_button()
	panel_settings.show()


func _tutup_settings():
	_on_sfx_button()
	panel_settings.hide()


func _on_tombol_keluar_pressed():
	_on_sfx_button()
	get_tree().paused = false
	await get_tree().create_timer(0.25).timeout
	get_tree().change_scene_to_file("res://main_menu.tscn")


func _ubah_bgm(nilai):
	print("Slider BGM: ", nilai)
	Pengaturan.ubah_bgm(nilai)


func _ubah_sfx(nilai):
	Pengaturan.ubah_sfx(nilai)


func _on_sfx_button():
	if sfx_button != null and sfx_button.stream != null:
		sfx_button.stop()
		sfx_button.play()
