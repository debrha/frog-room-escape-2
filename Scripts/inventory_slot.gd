class_name InventorySlot
extends Control

var item: Item = null
var num: int
var background = Sprite2D.new()
var item_sprite: Sprite2D

func _init(n:int) -> void:
	num = n

func _ready() -> void:
	background.texture = load("res://Resources/Art/InventoryShadow3.png")
	custom_minimum_size = background.texture.get_size() * 1.05
	background.position = Vector2(background.texture.get_width() / 2, background.texture.get_height() / 2)
	add_child(background)

func is_empty() -> bool:
	return item == null
	
func set_item(i:Item) -> void:
	item = i
	item_sprite = Sprite2D.new()
	item_sprite.texture = item.icon
	var s = 0.5
	item_sprite.scale = Vector2(s, s)
	item_sprite.position = background.position
	add_child(item_sprite)
	print("Inventory Slot ", num ," set_item: ", item.name)
	
func clear() -> void:
	item = null
	remove_child(item_sprite)
	
func _get_drag_data(_at_position: Vector2) -> Variant:
	if item == null:
		return null
	
	var preview := Control.new()
	var item_sprite = Sprite2D.new()
	item_sprite.texture = item.icon
	var s = 0.7
	item_sprite.scale = Vector2(s, s)
	item_sprite.self_modulate.a = 0.7
	preview.add_child(item_sprite)
	set_drag_preview(preview)
	
	modulate.a = 0.4
	return {"item": item, "slot": self}
	
func _notification(what: int) -> void:
	# Runs after any drag ends, whether or not the drop succeeded.
	if what == NOTIFICATION_DRAG_END:
		modulate.a = 1.0
