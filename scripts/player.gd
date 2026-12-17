extends CharacterBody2D

@export var speed: float = 250.0

func _physics_process(_delta: float) -> void:
	# Get left/right and up/down arrow input from arrow keys
	#map this in seetings before u forget
	var inputDirection := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	
	# velocity and moving function
	velocity = inputDirection * speed
	move_and_slide()
