
extends Control

var slots: Array[TextureRect] = []
var items: Array = []

var slot_terpilih: int = -1


func _ready() -> void:
	var wadah_slot = $HBoxContainer

	for background in wadah_slot.get_children():
		var icon = background.get_node_or_null("Icon Barang") as TextureRect

		if icon == null:
			push_error("Icon Barang tidak ditemukan pada " + background.name)
			continue

		icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED

		icon.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
		icon.offset_left = 10
		icon.offset_top = 10
		icon.offset_right = -10
		icon.offset_bottom = -10

		slots.append(icon)

	items.resize(slots.size())
	items.fill(null)

	for i in range(slots.size()):
		slots[i].texture = null

		var background = slots[i].get_parent()
		background.mouse_filter = Control.MOUSE_FILTER_STOP
		slots[i].mouse_filter = Control.MOUSE_FILTER_IGNORE

		background.gui_input.connect(_on_slot_diklik.bind(i))


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		match event.keycode:
			KEY_1:
				pilih_slot(0)

			KEY_2:
				pilih_slot(1)

			KEY_3:
				pilih_slot(2)

			KEY_F:
				if slot_terpilih != -1:
					kembalikan_item(slot_terpilih)

			KEY_E:
				if slot_terpilih != -1:
					serahkan_barang()


func pilih_slot(indeks: int) -> void:
	if indeks < 0 or indeks >= items.size():
		return

	if items[indeks] == null:
		print("Slot ", indeks + 1, " kosong!")
		return

	slot_terpilih = indeks

	print("Barang dipilih: ", items[indeks]["nama"])


func serahkan_barang() -> void:

	if slot_terpilih == -1:
		print("Pilih barang terlebih dahulu!")
		return

	if items[slot_terpilih] == null:
		print("Slot kosong!")
		return

	print("===== PROSES MENYERAHKAN BARANG =====")

	# Mencari pemain
	var pemain = get_tree().get_first_node_in_group("player")

	if pemain == null:
		print("ERROR: Player tidak ditemukan dalam group player!")
		return

	print("Player ditemukan: ", pemain.name)

	# Mencari NPC
	var semua_npc = get_tree().get_nodes_in_group("npc")

	print("Jumlah NPC terdeteksi: ", semua_npc.size())

	var npc_terdekat = null
	var jarak_terdekat = 750.0

	for npc in semua_npc:

		print("Nama NPC: ", npc.name)
		print("Sudah sampai: ", npc.sudah_sampai)
		print("Sudah diterima: ", npc.sudah_diterima)

		if not npc.sudah_sampai:
			continue

		if npc.sudah_diterima:
			continue

		var jarak = pemain.global_position.distance_to(
			npc.global_position
		)

		print("Jarak pemain ke NPC: ", jarak)

		if jarak < jarak_terdekat:
			jarak_terdekat = jarak
			npc_terdekat = npc

	# Jika NPC tidak ditemukan
	if npc_terdekat == null:
		print("NPC tidak ditemukan atau belum sampai di kasir!")
		return

	# Mengirim barang
	var nama_barang = items[slot_terpilih]["nama"]

	print("Barang diberikan: ", nama_barang)

	var berhasil = npc_terdekat.terima_barang(nama_barang)

	if berhasil:
		$SFXConfirm.play()
		
		var data = items[slot_terpilih]

		if is_instance_valid(data["kartu"]):
			data["kartu"].queue_free()

		items[slot_terpilih] = null
		slots[slot_terpilih].texture = null
		slot_terpilih = -1

		print("Barang berhasil diserahkan!")


func tambah_item(nama: String, icon: Texture2D, kartu: Control) -> bool:
	if icon == null or kartu == null:
		return false

	var indeks = items.find(null)

	if indeks == -1:
		print("Inventory penuh!")
		return false

	var parent_asal = kartu.get_parent()
	var posisi_asal = kartu.get_index()

	items[indeks] = {
		"nama": nama,
		"icon": icon,
		"kartu": kartu,
		"parent": parent_asal,
		"posisi": posisi_asal
	}

	slots[indeks].texture = icon
	parent_asal.remove_child(kartu)
	
	$SFXItemPickup.play()

	print(nama, " berhasil diambil!")

	return true


func _on_slot_diklik(event: InputEvent, indeks: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			pilih_slot(indeks)


func kembalikan_item(indeks: int) -> void:
	if indeks < 0 or indeks >= items.size():
		return

	if items[indeks] == null:
		print("Slot ", indeks + 1, " kosong!")
		return

	var data = items[indeks]

	var kartu: Control = data["kartu"]
	var parent_asal: Node = data["parent"]
	var posisi_asal: int = data["posisi"]

	if not is_instance_valid(kartu) or not is_instance_valid(parent_asal):
		push_error("Barang atau rak asal tidak ditemukan!")
		return

	parent_asal.add_child(kartu)

	parent_asal.move_child(
		kartu,
		clampi(posisi_asal, 0, parent_asal.get_child_count() - 1)
	)

	kartu.show()

	print(data["nama"], " berhasil dikembalikan ke rak!")

	items[indeks] = null
	slots[indeks].texture = null

	slot_terpilih = -1
