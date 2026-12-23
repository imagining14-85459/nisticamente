extends CharacterBody2D

@export var speed: float = 250.0

func _ready():
	add_to_group("player")
func _physics_process(_delta: float) -> void:
	# Get left/right and up/down arrow input from arrow keys
	#map this in seetings before u forget
	var inputDirection := Input.get_vector("left", "right", "up", "down")
	
	# velocity and moving function
	velocity = inputDirection * speed
	move_and_slide()
