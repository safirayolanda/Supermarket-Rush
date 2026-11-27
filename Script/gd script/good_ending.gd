
extends Control

@onready var tombol_main_lagi = $TombolContainer/TombolMainLagi
@onready var tombol_menu_utama = $TombolContainer/TombolMenuUtama
@onready var suara_klik = $SuaraKlik

func _ready():
	tombol_main_lagi.pressed.connect(_main_lagi)
	tombol_menu_utama.pressed.connect(_menu_utama)

func _main_lagi():
	GameData.total_koin = 0
	suara_klik.play()
	await suara_klik.finished
	get_tree().change_scene_to_file("res://intro_hari.tscn")

func _menu_utama():
	suara_klik.play()
	await suara_klik.finished
	get_tree().change_scene_to_file("res://main_menu.tscn")
