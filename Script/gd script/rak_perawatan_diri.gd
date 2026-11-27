extends Node2D

const INVENTORY_PERAWATAN_DIRI = preload("res://inventory_rakPerawatanDiri.tscn")

var pemain_dekat = false
var inventory_perawatan_diri: Control


func _ready():
	var canvas = get_tree().current_scene.find_child("CanvasLayer", true, false)

	if canvas == null:
		push_error("CanvasLayer tidak ditemukan!")
		return

	inventory_perawatan_diri = INVENTORY_PERAWATAN_DIRI.instantiate()
	canvas.add_child(inventory_perawatan_diri)
	inventory_perawatan_diri.hide()


func _unhandled_input(event):
	if not pemain_dekat:
		return

	if event is InputEventKey:
		if event.keycode == KEY_E and event.pressed and not event.echo:
			if inventory_perawatan_diri != null:
				inventory_perawatan_diri.show()
				get_viewport().set_input_as_handled()


func _on_area_2d_body_entered(body):
	if body.name == "player":
		pemain_dekat = true


func _on_area_2d_body_exited(body):
	if body.name == "player":
		pemain_dekat = false
