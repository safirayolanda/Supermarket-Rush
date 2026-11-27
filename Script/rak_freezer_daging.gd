extends Node2D

const INVENTORY_DAGING = preload("res://inventory_rakDaging.tscn")

var pemain_dekat = false
var inventory_daging: Control


func _ready():
	var canvas = get_tree().current_scene.find_child("CanvasLayer", true, false)

	if canvas == null:
		push_error("CanvasLayer tidak ditemukan!")
		return

	inventory_daging = INVENTORY_DAGING.instantiate()
	canvas.add_child(inventory_daging)
	inventory_daging.hide()


func _unhandled_input(event):
	if not pemain_dekat:
		return

	if event is InputEventKey:
		if event.keycode == KEY_E and event.pressed and not event.echo:
			if inventory_daging != null:
				inventory_daging.show()
				get_viewport().set_input_as_handled()
				print("Inventory Daging dibuka!")


func _on_area_2d_body_entered(body):
	if body.name == "player":
		pemain_dekat = true
		print("Player dekat Rak Daging")


func _on_area_2d_body_exited(body):
	if body.name == "player":
		pemain_dekat = false
		print("Player menjauhi Rak Daging")
