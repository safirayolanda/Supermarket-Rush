extends Camera2D

@export var target: Node2D

func _ready():
	if target == null:
		target = get_tree().get_first_node_in_group("player")
	make_current()

func _process(_delta):
	if target:
		global_position = target.global_position
