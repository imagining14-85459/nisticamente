extends Area2D

@export var recharge_cost: int = 5
@export var upgrade_cost: int = 50

var player_near: bool = false

func _unhandled_input(event: InputEvent) -> void:
	if not player_near:
		return
	var hud = get_tree().current_scene.get_node("ScannerHUD")
	
	if event.is_action_pressed("interact"):
		if GameState.scanner_charges == GameState.max_scanner_charges:
			hud.show_message("Scanner is alr fully charged")
		elif GameState.currency >= recharge_cost:
				GameState.currency -= recharge_cost
				GameState.scanner_charges = GameState.max_scanner_charges
				hud.show_message("RECHARGED")
		else:
			hud.show_message("Need " + str(recharge_cost) + " Currency to recharge! (You have: " + str(GameState.currency) + ")") 
	#will add different input later, i dont like this but you press U for now
	elif event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_U:
		if GameState.currency >= upgrade_cost:
			GameState.currency -= upgrade_cost
			GameState.scanner_tier += 1
			GameState.max_scanner_charges += 2
			GameState.scanner_charges = GameState.max_scanner_charges
			hud.show_message("UPGRADED TO TIER " + str(GameState.scanner_tier) + "! Max battery: " + str(GameState.max_scanner_charges))
	else:
		hud.show_message("Need " + str(upgrade_cost) + " Currency for Tier " + str(GameState.scanner_tier + 1) + " upgrade!")

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		player_near = true
		var hud = get_tree().current_scene.get_node("ScannerHUD")
		hud.show_message("[TECH KIOSK - Currency: " + str(GameState.currency) + "]\nPress E: Recharge (" + str(recharge_cost) + ") | Press U: Upgrade Tier (" + str(upgrade_cost) + ")")
func _on_body_exited(body: Node2D) -> void:
	if not is_inside_tree():
		return
	if body.name == "Player":
		player_near = false
		get_tree().current_scene.get_node("ScannerHUD").hide_scan()
