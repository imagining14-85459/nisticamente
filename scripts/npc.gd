extends CharacterBody2D

# No longer pure/random numbers, calculate NPC's heartbeat based on identity
#current district danger, and then tier of scanner tech determines reading accuracy
@export var npcName: String = "Person"
@export var identity: String = "Auto"
#demon or human or god or smth
@export var heartbeat: int = 72
@export var max_hp: int = 100
@export var is_hostile: bool = false
#(if its hostile u gotta try to sneak past it)
#or that gangsta gon jump you

# WHATS NEEDED: adding spawn variables so NPC's are either waiting to battle,
#useless, there for a reason, for a mission, are monsters, or a humans
#some monsters aren't even disguised, they just come at you for the sake of your
#humanity. 
var player_near: bool = false

func _ready() -> void:
	if identity == "Auto":
		var roll:= randf()
		if GameState.zone_danger >= 3 and roll > 0.60:
			identity = "Demon"
		elif GameState.zone_danger >= 2 and roll > 0.75:
			identity = "Demon"
			
		elif roll > 0.90:
			identity = "God"
		else:
			identity = "Human"
	if identity == "Human":
		heartbeat = randi_range(60, 100)
	elif identity == "Demon":
		if randf() > 0.2:
			heartbeat = 0 
		else:
			heartbeat = randi_range(5, 20)
		max_hp = 100
	elif identity == "God":
		heartbeat = randi_range(180, 300)
		max_hp = 160
		
func _unhandled_input(event: InputEvent) -> void:
	if player_near and not is_hostile and event.is_action_pressed("interact"):
		scan_heartbeat()

func scan_heartbeat() -> void: 
	var hud = get_tree().current_scene.get_node("ScannerHUD")
	
	if GameState.scanner_charges == 0:
		hud.show_message("BATTERY EMPTY! Recharge or upgrade your scanner.")
		return
		
	GameState.scanner_charges -= 1
	
	# Tier 1 scanner has a 30% chance to glitch
	var displayed_bpm := heartbeat
	var glitch_chance := 0.30 / GameState.scanner_tier
	if randf() < glitch_chance:
		displayed_bpm = max(0, heartbeat + randi_range(-40, 50))
	hud.show_scan(npcName, identity, max_hp, displayed_bpm)
	
func _on_scanner_zone_body_entered(body: Node2D) -> void:
	if body.name != "Player":
		return
	player_near = true
	var hud = get_tree().current_scene.get_node("ScannerHUD")
	
	if is_hostile:
		#if u are spotted i want some audio sound to play, remember to add that
		print("SPOTTED BY", npcName, "!")
		GameState.current_enemy_name = npcName
		GameState.current_enemy_identity = identity
		GameState.current_enemy_hp = max_hp
		get_tree().change_scene_to_file("res://scenes/Battlescene.tscn")
	else:
		hud.show_message("[Press E to scan " + npcName +"]")
	
func _on_scanner_zone_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		player_near = false 
		get_tree().current_scene.get_node("ScannerHUD").hide_scan()
