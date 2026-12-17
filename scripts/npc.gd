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
	var hud = get_tree().current_scene.get_node("ScannerHUD")
	hud.show_scan(npcName, heartbeat)
	
func _on_scanner_zone_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		player_near = true
		print("Press E to scan ", npcName)
	
func _on_scanner_zone_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		player_near = false 
		var hud = get_tree().current_scene.get_node("ScannerHUD")
		hud.hide_scan()
