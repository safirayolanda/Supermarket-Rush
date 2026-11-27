extends Control

@export var gameplay_scene: PackedScene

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
	judul.text = "HARI PERTAMA"

	var teks = [
		"Hari ini adalah hari pertamamu\nmenjadi karyawan magang di sebuah supermarket.",
		"Kamu harus membuktikan\nkemampuanmu dalam melayani pelanggan.",
        "Kamu harus melewati masa percobaan selama\ntiga hari dan membuat pelanggan puas\nagar bisa diterima bekerja."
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
	if gameplay_scene != null:
		get_tree().change_scene_to_packed(gameplay_scene)
	else:
		print("Scene gameplay belum dipilih!")
