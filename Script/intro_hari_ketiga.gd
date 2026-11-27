extends Control

@onready var judul = $JudulHari
@onready var narasi = $Narasi
@onready var target = $Target
@onready var tombol = $TombolLanjut

var sedang_mengetik = false

func _ready():
	narasi.text = ""
	target.hide()
	tombol.hide()
	tombol.pressed.connect(_mulai_game)
	mulai_intro()

func mulai_intro():
	judul.text = "HARI KETIGA"

	var teks = [
		"Kamu telah berhasil melewati dua hari\npertama sebagai karyawan magang di supermarket ini.",
		"Hari ini adalah hari terakhirmu dalam masa percobaan.",
        "Kamu harus melayani tujuh pelanggan dengan baik. Buktikan bahwa kamu layak menjadi karyawan tetap!"
	]

	for kalimat in teks:
		await ketik_teks(kalimat)
		await get_tree().create_timer(1.2).timeout
		narasi.text = ""

	target.show()
	tombol.show()

func ketik_teks(teks: String):
	sedang_mengetik = true
	narasi.text = ""
	
	$SFXKetikan.play()
	
	for huruf in teks:
		narasi.text += huruf
		await get_tree().create_timer(0.035).timeout

	$SFXKetikan.stop()
	sedang_mengetik = false

func _mulai_game():
	get_tree().change_scene_to_file("res://node_2d_hari3.tscn")
