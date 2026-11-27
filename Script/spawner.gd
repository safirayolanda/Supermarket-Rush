
extends Node

const DAFTAR_NPC = [
	preload("res://npc_2.tscn"),
	preload("res://npc_3.tscn")
]

@export var jeda_npc: float = 3.0

var indeks_npc = 0
var jumlah_selesai = 0
var target_harian = 3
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
		print("ERROR: NPC awal tidak ditemukan!")
		return

	npc_awal.selesai_keluar.connect(_on_npc_selesai_keluar)

	print("Spawner terhubung dengan NPC pertama!")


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
		print("HARI PERTAMA SELESAI!")
		get_tree().call_deferred(
			"change_scene_to_file",
			"res://intro_hari_kedua.tscn"
		)
		return

	if indeks_npc >= DAFTAR_NPC.size():
		return

	await get_tree().create_timer(jeda_npc).timeout

	var npc_baru = DAFTAR_NPC[indeks_npc].instantiate()

	npc_baru.selesai_keluar.connect(_on_npc_selesai_keluar)

	induk.add_child(npc_baru)

	npc_baru.global_position = induk.get_node("TitikMasuk").global_position

	print("NPC ke-", indeks_npc + 2, " berhasil dimunculkan!")

	indeks_npc += 1
