class_name InventorySlot
extends Control # extend Control to get rid of the gray rectangle

var item: Item = null
var num: int
var background = Sprite2D.new()

func _init(n:int) -> void:
	num = n

func _ready() -> void:
	#custom_minimum_size = Vector2(10, 180)
	background.texture = load("res://Resources/Art/InventoryShadow3.png")
	custom_minimum_size = background.texture.get_size() * 1.05
	background.position = Vector2(background.texture.get_width() / 2, background.texture.get_height() / 2)
	add_child(background)

func is_empty() -> bool:
	return item == null
	
func set_item(i:Item) -> void:
	item = i
	var item_sprite = Sprite2D.new()
	item_sprite.texture = item.icon
	var s = 0.5
	item_sprite.scale = Vector2(s, s)
	item_sprite.position = background.position
	add_child(item_sprite)
	print("Inventory Slot ", num ," set_item: ", item.name)
