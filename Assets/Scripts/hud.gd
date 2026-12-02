extends Control
class_name HUD

var empty_heart_texture = "res://Assets/Sprites/Empty Heart.png"
var full_heart_texture = "res://Assets/Sprites/Full Heart.png"

@export var heart_container : HBoxContainer

const heart_size = Vector2(70,70)

func update_hearts(full_hearts, total_hearts):
	for child in heart_container.get_children():
		child.queue_free()
	for i in range(total_hearts):
		if full_hearts > i:
			heart_container.add_child(create_texture_rect(load(full_heart_texture),Vector2(10+(i*80),10),heart_size))
		else:
			heart_container.add_child(create_texture_rect(load(empty_heart_texture),Vector2(10+(i*80),10),heart_size))


func create_texture_rect(texture: Texture2D, position: Vector2, minimum_size: Vector2) -> TextureRect:
	var tex_rect = TextureRect.new()
	tex_rect.texture = texture
	
	tex_rect.expand_mode = TextureRect.EXPAND_KEEP_SIZE
	tex_rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT
	
	tex_rect.custom_minimum_size  = minimum_size
	
	tex_rect.position = position
	
	return tex_rect
