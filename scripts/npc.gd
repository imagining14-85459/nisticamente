extends CharacterBody2D

@export var npcName: String = "Nitrate"
@export var identity: String = "Demon"
#demon or human or god or smth
@export var heartbeat: int = 0 

var player_near: bool = true

func _unhandled_input(event: InputEvent) -> void:
	if player_near and event.is_action_pressed("interact"):
		scan_heartbeat()

func scan_heartbeat() -> void: 
	print("scanning...")
	if heartbeat == 0:
		print("Warning no heartbeat detecetd")
	elif heartbeat > 150:
		print("Anomaly", heartbeat, " BPM")
	else:
		print("Normal human pulse", heartbeat, " BPM")
	
func _on_scanner_zone_body_entered(body: Node2D) -> void:
	print("in zone (error checking only get rid of this)")
	if body.name == "Player":
		player_near = true
		print("Press E to scan ", npcName)
	
func _on_scanner_zone_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		player_near = false 
