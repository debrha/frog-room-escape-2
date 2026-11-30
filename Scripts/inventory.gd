class_name Inventory

extends Node

var items: Array = []  # Stores collected items

func add_item(item_name: String):
	items.append(item_name)
	print("Inventory: ", items)  # Debug log
	update_inventory_ui()  # Update the UI

func update_inventory_ui():
	# This function will update the UI to show the inventory
	# You'll implement this in the UI scene
	pass
