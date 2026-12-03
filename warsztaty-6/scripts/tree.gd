@tool
extends StaticBody2D


@onready var sprite: Sprite2D = $Tree

const texture_uid: String = "uid://5nfgr6qnpeaj"


func _ready() -> void:
	if Engine.is_editor_hint():
		if sprite.texture == null:
			sprite.texture = load(texture_uid)
			sprite.hframes = 3
			sprite.frame = randi_range(0, 2)
