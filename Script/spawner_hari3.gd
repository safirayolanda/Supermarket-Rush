extends Node

const DAFTAR_NPC = [
	preload("res://npc_2.tscn"),
	preload("res://npc_3.tscn"),
	preload("res://npc.tscn")
]

@export var jeda_npc: float = 3.0

var indeks_npc = 0
var jumlah_selesai = 0
var target_harian = 7
var induk
var label_target

func _ready():
	induk = get_parent()
	label_target = induk.find_child("TargetHari", true, false)

	if label_target == null:
		push_error("Label TargetHari tidak ditemukan!")
		return

	perbarui_target()

	var npc_awal = induk.get_node_or_null("NPC")

	if npc_awal == null:
		push_error("NPC awal tidak ditemukan!")
		return

	npc_awal.selesai_keluar.connect(_on_npc_selesai_keluar)
	print("Spawner Hari Ketiga aktif!")

func perbarui_target():
	label_target.text = "TARGET PELANGGAN: %d/%d" % [
		jumlah_selesai,
		target_harian
	]

func _on_npc_selesai_keluar():
	jumlah_selesai += 1
	perbarui_target()

	print("Pelanggan selesai: ", jumlah_selesai, "/", target_harian)

	if jumlah_selesai >= target_harian:
		print("HARI KETIGA SELESAI!")
		
		if GameData.total_koin >= 240:
			print("GOOD ENDING")
			get_tree().call_deferred(
				"change_scene_to_file",
				"res://good_ending.tscn"
			)
		else:
			print("BAD ENDING!")
			get_tree().call_deferred(
				"change_scene_to_file",
				"res://bad_ending.tscn"
			)
			
		return

	await get_tree().create_timer(jeda_npc).timeout

	var npc_baru = DAFTAR_NPC[indeks_npc].instantiate()

	if indeks_npc == 2:
		npc_baru.set_script(load("res://npc.gd"))
		npc_baru.scale = Vector2(0.75, 0.75)

	npc_baru.position = induk.to_local(
		induk.get_node("TitikMasuk").global_position
	)

	npc_baru.set_process(true)
	npc_baru.set_physics_process(true)

	induk.add_child(npc_baru)

	if npc_baru.has_signal("selesai_keluar"):
		npc_baru.selesai_keluar.connect(_on_npc_selesai_keluar)
	else:
		push_error("Signal selesai_keluar tidak ditemukan!")

	print("NPC baru berhasil dimunculkan: ", npc_baru.name)

	indeks_npc = (indeks_npc + 1) % DAFTAR_NPC.size()
