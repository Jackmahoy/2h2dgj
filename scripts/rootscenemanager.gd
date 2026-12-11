extends Node

var gamescene=load("res://scenes/gameplay.tscn").instantiate()
var enviscene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	loadplay("test")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func loadplay(env) -> void:
	add_child(gamescene)
	enviscene=load("res://scenes/envi/"+env+".tscn").instantiate()
	gamescene.add_child(enviscene)
