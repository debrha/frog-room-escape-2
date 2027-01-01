extends Area2D

enum ItemState { CLOSED, OPEN, EMPTY_OPEN, EMPTY_CLOSED }

var state = ItemState.CLOSED

var open:Sprite2D
var lit:Sprite2D
var unlit:Sprite2D

func _ready() -> void:
	open = $CabinetEmptyDark as Sprite2D
	unlit = $CabinetEmptyDark/LanternDark_0_75x as Sprite2D
	lit = $LanternLit_0_75x as Sprite2D
	$CabinetControl.key_used.connect(_on_key_used)
	
func _on_key_used():
	open.visible = true
	unlit.visible = true
	$KeyInLock.visible = true
	state = ItemState.OPEN
	$WindowOpen.play()
	GameManager.object_cabinet_clicked.emit()

func _input_event(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:	
		if state == ItemState.OPEN:
			#add lamp to inventory
			InventoryUi.add_item_to_slot("lamp")
			open.visible = true
			unlit.visible = false
			lit.visible = false
			state = ItemState.EMPTY_OPEN
		elif state == ItemState.EMPTY_OPEN:
			open.visible = false
			unlit.visible = false
			state = ItemState.EMPTY_CLOSED
			$WindowOpen.play()
		elif state == ItemState.EMPTY_CLOSED:
			open.visible = true
			unlit.visible = false
			state = ItemState.EMPTY_OPEN
			$WindowOpen.play()
			
