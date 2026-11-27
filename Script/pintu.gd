
extends Node2D

var pemain_dekat = false
var npc_dekat = false
var pintu_terbuka = false
var tombol_sebelumnya = false

func _process(_delta):
	var anim = get_node_or_null("AnimatedSprite2D")
	var area = get_node_or_null("Area2D")
	var tabrakan = get_node_or_null("StaticBody2D/CollisionShape2D")

	if anim == null or area == null or tabrakan == null:
		return

	pemain_dekat = false
	npc_dekat = false

	for badan in area.get_overlapping_bodies():
		if badan.name == "player":
			pemain_dekat = true
		elif badan.is_in_group("npc"):
			npc_dekat = true

	var tombol_sekarang = Input.is_key_pressed(KEY_E)

	if npc_dekat or (pemain_dekat and tombol_sekarang and not tombol_sebelumnya):
		if not pintu_terbuka:
			pintu_terbuka = true
			anim.play("Buka")
			tabrakan.set_deferred("disabled", true)

	tombol_sebelumnya = tombol_sekarang

	if not pemain_dekat and not npc_dekat and pintu_terbuka:
		pintu_terbuka = false
		anim.play("Tutup")
		tabrakan.set_deferred("disabled", false)
