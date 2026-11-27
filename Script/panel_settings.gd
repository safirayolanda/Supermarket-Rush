
extends Panel

@onready var sfx_button = find_child("SFXButton", true, false)


func _ready() -> void:
	var tombol_kembali = find_child("TombolKembali", true, false)

	if tombol_kembali == null:
		push_error("TombolKembali tidak ditemukan!")
		return

	tombol_kembali.pressed.connect(_tutup_settings)


func _tutup_settings() -> void:
	if sfx_button != null:
		sfx_button.play()

	hide()
