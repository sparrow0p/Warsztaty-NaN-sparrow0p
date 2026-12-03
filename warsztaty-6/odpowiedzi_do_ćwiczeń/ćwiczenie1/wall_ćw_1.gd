@tool
class_name WallĆwI
extends StaticBody2D


@export var length: int:
	get:
		return length
	set(value):
		value = clampi(value, 0, 100)
		length = value
		set_length(value)

@export var sprite_node: Node2D

@export var collision_shape: CollisionShape2D:
	get:
		return collision_shape
	set(value):
		if value != null:
			value.shape = RectangleShape2D.new()
			value.shape.size = Vector2(length * texture_width, 4)
		
		collision_shape = value

@export var texture: Texture2D = load("uid://cfai5tvlclw2q"):
	get:
		return texture
	set(value):
		texture = value
		texture_width = value.get_width()
		update_width()

var texture_width: int = 8


func set_length(value):
	if not Engine.is_editor_hint():
		return
	
	collision_shape.shape.size.x = value * texture_width
	collision_shape.position.x = value * (texture_width / 2.0) - texture_width / 2.0
	
	if sprite_node:
		var child_count: int = sprite_node.get_child_count()
		
		if child_count > value:
			#var nodes: Array[Node] = sprite_node.get_children().filter(func(sprite: Sprite2D): return sprite.get_index() >= value)
			var nodes: Array[Node] = []
			for child in sprite_node.get_children():
				if child.get_index() >= value:
					nodes.append(child)
			
			for node in nodes:
				node.queue_free()
			
		elif child_count < value:
			for i in range(child_count, value):
				var sprite = Sprite2D.new()
				sprite.texture = texture
				sprite_node.add_child(sprite, true)
				sprite.owner = get_tree().edited_scene_root
				sprite.position.x = i * texture_width
				sprite.position.y = -14


func update_width():
	if not Engine.is_editor_hint():
		return
	
	collision_shape.shape.size.x = length * texture_width
	collision_shape.position.x = length * (texture_width / 2.0) - texture_width / 2.0
	
	for i in sprite_node.get_child_count():
		var sprite: Sprite2D = sprite_node.get_child(i)
		sprite.position.x = i * texture_width
		sprite.texture = texture
