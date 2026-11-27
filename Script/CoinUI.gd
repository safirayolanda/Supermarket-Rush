
extends CanvasLayer

@onready var label_koin = $HBoxContainer/Label
@onready var efek_koin = $EfekKoin
@onready var sfx_koin = $SFXKoin

func _ready():
	efek_koin.text = ""
	efek_koin.visible = false
	label_koin.text = str(GameData.total_koin)


func ubah_koin(jumlah: int):
	GameData.total_koin += jumlah
	GameData.total_koin = max(0, GameData.total_koin)

	label_koin.text = str(GameData.total_koin)

	efek_koin.visible = true
	efek_koin.position = Vector2(
		get_viewport().get_visible_rect().size.x - 150,
		65
	)

	if jumlah > 0:
		efek_koin.text = "+" + str(jumlah)
		efek_koin.add_theme_color_override(
			"font_color", Color.GREEN
		)
	else:
		efek_koin.text = str(jumlah)
		efek_koin.add_theme_color_override(
			"font_color", Color.RED
		)

	sfx_koin.play()

	await get_tree().create_timer(1.2).timeout

	efek_koin.visible = false
