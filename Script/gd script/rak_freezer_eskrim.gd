extends Node2D

const INVENTORY_ES_KRIM = preload("res://inventory_rakEsKrim.tscn")

var pemain_dekat = false
var inventory_es_krim: Control


func _ready():
	var canvas = get_tree().current_scene.find_child("CanvasLayer", true, false)

	if canvas == null:
		push_error("CanvasLayer tidak ditemukan!")
		return

	inventory_es_krim = INVENTORY_ES_KRIM.instantiate()
	canvas.add_child(inventory_es_krim)
	inventory_es_krim.hide()


func _unhandled_input(event):
	if not pemain_dekat:
		return

	if event is InputEventKey:
		if event.keycode == KEY_E and event.pressed and not event.echo:
			if inventory_es_krim != null:
				inventory_es_krim.show()
				get_viewport().set_input_as_handled()


func _on_area_2d_body_entered(body):
	if body.name == "player":
		pemain_dekat = true


func _on_area_2d_body_exited(body):
	if body.name == "player":
		pemain_dekat = false
