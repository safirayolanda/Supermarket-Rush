extends Control

@onready var grid_barang = $PanelInventory/AreaBarang/GridBarang

var inventory_player: Node = null


func _ready() -> void:
	hide()

	# Cari node yang memiliki fungsi tambah_item
	inventory_player = cari_inventory_player()

	if inventory_player == null:
		push_error("Script InventoryPlayer tidak ditemukan!")
		return

	# Aktifkan klik pada semua kartu barang
	for kartu in grid_barang.get_children():
		if kartu is Control:
			kartu.mouse_filter = Control.MOUSE_FILTER_STOP
			kartu.gui_input.connect(_on_kartu_diklik.bind(kartu))


func cari_inventory_player() -> Node:
	var scene = get_tree().current_scene

	if scene != null:
		if scene.has_method("tambah_item"):
			return scene

	# Cari node yang benar-benar memiliki fungsi tambah_item
	for node in get_tree().root.find_children("*", "", true, false):
		if node.has_method("tambah_item"):
			return node

	return null


func _on_kartu_diklik(event: InputEvent, kartu: Control) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:

			if inventory_player == null:
				return

			var gambar = kartu.get_node_or_null("GambarBarang") as TextureRect
			var nama = kartu.get_node_or_null("NamaBarang") as Label

			if gambar == null or nama == null:
				push_error("GambarBarang atau NamaBarang tidak ditemukan!")
				return

			var berhasil = inventory_player.call(
				"tambah_item",
				nama.text,
				gambar.texture,
				kartu
			)

			if berhasil:
				print(nama.text, " berhasil masuk inventory!")

			get_viewport().set_input_as_handled()


func _on_tombol_close_pressed() -> void:
	$SFXTutup.play()
	hide()
