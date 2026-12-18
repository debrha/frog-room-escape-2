extends Node2D

@onready var spr=load("res://Resources/Art/Firefly1.png")
var s
var first=false
var second=false

# Called when the node enters the scene tree for the first time.
func _ready():
	s=Sprite2D.new()
	s.texture=spr
	$Path2D/PathFollow2D.add_child(s)
	first=true
	
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float):
	$Path2D/PathFollow2D.set_offset($Path2D/PathFollow2D.get_off)
