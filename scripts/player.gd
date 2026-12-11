extends CharacterBody2D

@export var dir:Vector2
@export var spe:float=100000
var dash:bool=false


func _ready() -> void:
	pass

func _physics_process(delta: float) -> void:
	run(delta)
	dasha()
	anim()
	move_and_slide()

func run(delta)->void:
	dir=delta*spe*Vector2(Input.get_axis("left","right"),Input.get_axis("up","down"))
	velocity=lerp(velocity,dir,0.1)
	
func anim():
	if dir!=Vector2(0,0):
		if dash==true:
			$Body.play("spooderdash")
		else:
			$Body.play("spooderwalk")
		
		rotation=lerp_angle(rotation,dir.angle()+PI/2,0.5)
	else:
		$Body.play("spooderstand")
	
func dasha()->void:
	if Input.is_action_pressed("space"):
		dash=true
		spe=250000
	else:
		dash=false
		spe=100000
		
		
		
