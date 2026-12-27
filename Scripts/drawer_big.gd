extends Area2D



enum ItemState { CLOSED, OPEN, EMPTY_OPEN, EMPTY_CLOSED }

var state = ItemState.CLOSED

var open:Sprite2D
var letter:Sprite2D

func _ready() -> void:
	open = get_node("FrogEscapeDarkDrawerLargeOpen_2x") as Sprite2D
	letter = get_node("LetterArt") as Sprite2D
	
func _input_event(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if state == ItemState.CLOSED:
			open.visible = true
			letter.visible = true
			state = ItemState.OPEN
			$Drawer1.play()
		elif state == ItemState.OPEN:
			#add letter to inventory
			InventoryUi.add_item_to_slot("letter")
			open.visible = true
			letter.visible = false
			state = ItemState.EMPTY_OPEN
			$FrictionSmall.play()
			
		elif state == ItemState.EMPTY_OPEN:
			open.visible = false
			letter.visible = false
			state = ItemState.EMPTY_CLOSED
			$Drawer1.play()

		elif ItemState.EMPTY_CLOSED:
			open.visible = true
			letter.visible = false
			state = ItemState.EMPTY_OPEN
			$Drawer1.play()
