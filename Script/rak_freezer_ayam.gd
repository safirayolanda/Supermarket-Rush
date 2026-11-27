extends Node2D

const INVENTORY_AYAM = preload("res://inventory_rakAyam.tscn")

var pemain_dekat = false
var inventory_ayam: Control


func _ready():
	var canvas = get_tree().current_scene.find_child("CanvasLayer", true, false)

	if canvas == null:
		push_error("CanvasLayer tidak ditemukan!")
		return

	inventory_ayam = INVENTORY_AYAM.instantiate()
	canvas.add_child(inventory_ayam)
	inventory_ayam.hide()


func _unhandled_input(event):
	if not pemain_dekat:
		return

	if event is InputEventKey:
		if event.keycode == KEY_E and event.pressed and not event.echo:
			if inventory_ayam != null:
				inventory_ayam.show()
				get_viewport().set_input_as_handled()
				print("Inventory Ayam dibuka!")


func _on_area_2d_body_entered(body):
	if body.name == "player":
		pemain_dekat = true
		print("Player dekat Rak Ayam")


func _on_area_2d_body_exited(body):
	if body.name == "player":
		pemain_dekat = false
		print("Player menjauhi Rak Ayam")
