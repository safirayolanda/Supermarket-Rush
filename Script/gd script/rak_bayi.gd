extends Node2D

const INVENTORY_PERLENGKAPAN_BAYI = preload("res://inventory_rakPerlengkapanBayi.tscn")

var pemain_dekat = false
var inventory_perlengkapan_bayi: Control


func _ready():
	var canvas = get_tree().current_scene.find_child("CanvasLayer", true, false)

	if canvas == null:
		push_error("CanvasLayer tidak ditemukan!")
		return

	inventory_perlengkapan_bayi = INVENTORY_PERLENGKAPAN_BAYI.instantiate()
	canvas.add_child(inventory_perlengkapan_bayi)
	inventory_perlengkapan_bayi.hide()


func _unhandled_input(event):
	if not pemain_dekat:
		return

	if event is InputEventKey:
		if event.keycode == KEY_E and event.pressed and not event.echo:
			if inventory_perlengkapan_bayi != null:
				inventory_perlengkapan_bayi.show()
				get_viewport().set_input_as_handled()


func _on_area_2d_body_entered(body):
	if body.name == "player":
		pemain_dekat = true


func _on_area_2d_body_exited(body):
	if body.name == "player":
		pemain_dekat = false
