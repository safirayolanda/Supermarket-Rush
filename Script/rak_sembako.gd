extends Node2D

const INVENTORY_MAKANAN = preload("res://inventory_rakMakananPokok.tscn")

var pemain_dekat = false
var inventory_makanan: Control


func _ready():
	var canvas = get_tree().current_scene.find_child("CanvasLayer", true, false)

	if canvas == null:
		push_error("CanvasLayer tidak ditemukan!")
		return

	inventory_makanan = INVENTORY_MAKANAN.instantiate()
	canvas.add_child(inventory_makanan)
	inventory_makanan.hide()


func _unhandled_input(event):
	if not pemain_dekat:
		return

	if event is InputEventKey:
		if event.keycode == KEY_E and event.pressed and not event.echo:
			if inventory_makanan != null:
				inventory_makanan.show()
				get_viewport().set_input_as_handled()


func _on_area_2d_body_entered(body):
	if body.name == "player":
		pemain_dekat = true


func _on_area_2d_body_exited(body):
	if body.name == "player":
		pemain_dekat = false
