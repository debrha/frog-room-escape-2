extends Area2D

enum ItemState { CLOSED, OPEN, EMPTY_OPEN, EMPTY_CLOSED }

var state = ItemState.CLOSED
var open: Sprite2D
var key: Sprite2D

func _ready() -> void:
	open = get_node("FrogEscapeDarkDrawerSmallOpen_2x") as Sprite2D
	key = get_node("FrogEscapeDarkKey_2x") as Sprite2D

func _input_event(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if state == ItemState.CLOSED:
			open.visible = true
			key.visible = true
			state = ItemState.OPEN
			$Drawer2.play()
		elif state == ItemState.OPEN:
			InventoryUi.add_item_to_slot("key")
			open.visible = true
			key.visible = false
			state = ItemState.EMPTY_OPEN
			$FreesoundCommunityKeyGet39925.play()
		elif state == ItemState.EMPTY_OPEN:
			open.visible = false
			key.visible = false
			state = ItemState.EMPTY_CLOSED
			$Drawer2.play()
		elif state == ItemState.EMPTY_CLOSED:
			open.visible = true
			key.visible = false
			state = ItemState.EMPTY_OPEN
			$Drawer2.play()
