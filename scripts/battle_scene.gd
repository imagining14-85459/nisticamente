extends Control

@onready var enemy_label: Label = $EnemyLabel
@onready var player_label: Label = $PlayerLabel
@onready var battle_log: Label = $BattleLog
@onready var move_buttons: HBoxContainer = $MoveButtons

var enemy_hp: int = 100
var humanity_plague: int = 0
var next_enemy_plague: int = 25 #telegraphing enemy damage
var turn_count: int = 1

func _ready() -> void:
	enemy_hp = GameState.current_enemy_hp
	calculate_next_enemy_intent()
	battle_log.text = GameState.current_enemy_name + " (" + GameState.current_enemy_identity + ") blocks you"
	update_ui()
	
func update_ui() -> void:
	enemy_label.text = (
		GameState.current_enemy_name + " [" + GameState.current_enemy_identity + "]\n"
		+ "HP: " + str(enemy_hp) + "\n"
		+ "NEXT PLAGUE: +" + str(next_enemy_plague) + "% Humanity"
	)
	player_label.text = (
		"Character (Lv. " + str(GameState.player_level) + ")\n"
		+ "Humanity Plague: " + str(humanity_plague) + "% / 100%"
	)

func calculate_next_enemy_intent() -> void:
	var base_plague := 15 + (GameState.zone_danger * 5)
	if turn_count % 3 == 0:
		next_enemy_plague = base_plague *2 
	else:
		next_enemy_plague = base_plague

# binding is 1.5x demons
func _on_binding_button_pressed() -> void:
	var power := 20 + (GameState.player_level * 6)
	var note := ""
	if GameState.current_enemy_identity == "Demon":
		power = int(power * 1.5)
		note = " (SUPER EFFECTIVE!)"
	enemy_hp = max(0, enemy_hp - power)
	battle_log.text = "Cast Binding Spell for " + str(power) + " dmg" + note
	update_ui()
	check_battle_end()

#spell 2 astral 1.5x gods
func _on_astral_button_pressed() -> void:
	var power := 20 + (GameState.player_level * 6)
	var note := ""
	if GameState.current_enemy_identity == "God":
		power = int(power * 1.5)
		note = " (SUPER EFFECTIVE!)"

	enemy_hp = max(0, enemy_hp - power)
	battle_log.text = "Cast Astral Spell for " + str(power) + " dmg" + note
	update_ui()
	check_battle_end()
	
func _on_purge_button_pressed() -> void:
	var purge_amount := 25 + (GameState.player_level * 5)
	humanity_plague = max(0, humanity_plague - purge_amount)
	battle_log.text = "Purged " + str(purge_amount) + "% Humanity Plague!"
	update_ui()
	enemy_turn()

func _on_flee_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/OverworldMap.tscn")

func check_battle_end() -> void:
	if enemy_hp == 0:
		move_buttons.visible = false
		GameState.currency += 25
		GameState.player_level += 1
		GameState.scanner_charges = GameState.max_scanner_charges
		battle_log.text = "VICTORY! +25 currency, Leveled Up to Level" + str(GameState.player_level) + ", Scanner Recharged!"
		await get_tree().create_timer(2.5).timeout
		get_tree().change_scene_to_file("res://scenes/OverworldMap.tscn")
		
	else:
		enemy_turn()

func enemy_turn() -> void:
	move_buttons.visible = false
	await get_tree().create_timer(1.0).timeout
	humanity_plague = min(100,humanity_plague + next_enemy_plague)
	battle_log.text = GameState.current_enemy_name + " inflicts +" + str(next_enemy_plague) + "% Humanity Plague!"
	turn_count += 1
	calculate_next_enemy_intent()
	update_ui()
	
	if humanity_plague >= 100:
		battle_log.text = "OVERWHELMED BY HUMANITY! Returning to " + GameState.current_zone + "..."
		await get_tree().create_timer(2.0).timeout
		get_tree().change_scene_to_file("res://scenes/OverworldMap.tscn")
		
	else:
		move_buttons.visible = true 
