extends CharacterBody2D

var dir

func _ready() -> void:
	pass

func _physics_process(delta: float) -> void:
	run(delta)
	

func run(delta)->void:
	dir=Vector2(Input.get_axis("down","up"),Input.get_axis("left","right"))
	if dir != Vector2(0,0):
		velocity=lerp(velocity,dir,1)
	
	move_and_slide()
