extends Node2D

const INVENTORY_PRODUK_KEBERSIHAN = preload("res://inventory_rakProdukKebersihan.tscn")

var pemain_dekat = false
var inventory_produk_kebersihan: Control


func _ready():
	var canvas = get_tree().current_scene.find_child("CanvasLayer", true, false)

	if canvas == null:
		push_error("CanvasLayer tidak ditemukan!")
		return

	inventory_produk_kebersihan = INVENTORY_PRODUK_KEBERSIHAN.instantiate()
	canvas.add_child(inventory_produk_kebersihan)
	inventory_produk_kebersihan.hide()


func _unhandled_input(event):
	if not pemain_dekat:
		return

	if event is InputEventKey:
		if event.keycode == KEY_E and event.pressed and not event.echo:
			if inventory_produk_kebersihan != null:
				inventory_produk_kebersihan.show()
				get_viewport().set_input_as_handled()


func _on_area_2d_body_entered(body):
	if body.name == "player":
		pemain_dekat = true


func _on_area_2d_body_exited(body):
	if body.name == "player":
		pemain_dekat = false
