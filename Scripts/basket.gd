extends Area2D

enum ItemState { CLOSED, OPEN, EMPTY_OPEN, EMPTY_CLOSED }

var state = ItemState.CLOSED

var closed:Sprite2D
var open:Sprite2D
var empty:Sprite2D

func _ready() -> void:
	closed = get_node("FrogEscapeBasketClosed_2x") as Sprite2D
	open = get_node("FrogEscapeBasketOpen_2x") as Sprite2D
	empty = get_node("BasketEmpty") as Sprite2D
	
func _input_event(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if state == ItemState.CLOSED:
			closed.visible = false  
			open.visible = true
			state = ItemState.OPEN
			$BasketSound.play()
		elif state == ItemState.OPEN:
			#add wood to inventory
			InventoryUi.add_item_to_slot("firewood")
			open.visible = false
			empty.visible = true
			state = ItemState.EMPTY_OPEN
			$FreesoundCommunityWoodImpact84721.play()
		elif state == ItemState.EMPTY_OPEN:
			empty.visible = false
			closed.visible = true
			state = ItemState.EMPTY_CLOSED
			$BasketSound.play()
		elif ItemState.EMPTY_CLOSED:
			closed.visible = false
			empty.visible = true
			state = ItemState.EMPTY_OPEN
			$BasketSound.play()
			
