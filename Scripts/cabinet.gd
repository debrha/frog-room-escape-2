#extends Area2D
#
#
#
#func _input_event(_viewport, event, _shape_idx):
	#if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		#var sprite = get_node("CabinetEmptyDark") as Sprite2D
		#if sprite:
			#sprite.visible = !sprite.visible  # Toggle visibility
			#GameManager.object_cabinet_clicked.emit()
			#$CollisionShape2D.disabled = true
			#print("cabinet signal sent")
#

#new states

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
	
	
func _input_event(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if state == ItemState.CLOSED:
			open.visible = true
			unlit.visible = true
			#lit.visible = false
			state = ItemState.OPEN
			$WindowOpen.play()
			GameManager.object_cabinet_clicked.emit()
			
		#elif state == ItemState.OPEN:
			#open.visible = true
			#unlit.visible = false
			#lit.visible = true
			#state = ItemState.LIT
			
		elif state == ItemState.OPEN:
			#add lamp to inventory
			InventoryUi.add_item_to_slot("lamp")
			open.visible = true
			unlit.visible = false
			lit.visible = false
			state = ItemState.EMPTY_OPEN
				
		elif state == ItemState.EMPTY_OPEN:
			open.visible = false
			unlit.visible = false
			#lit.visible = false
			state = ItemState.EMPTY_CLOSED
			$WindowOpen.play()
		elif ItemState.EMPTY_CLOSED:
			open.visible = true
			unlit.visible = false
			#lit.visible = false
			state = ItemState.EMPTY_OPEN
			$WindowOpen.play()
			
