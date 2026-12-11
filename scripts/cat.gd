extends CharacterBody2D

var spe
var target
var del=1
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Cat.play("walk")
	
	
