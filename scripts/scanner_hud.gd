extends CanvasLayer

@onready var scanner_box: Panel = $ScannerBox
@onready var status_label: Label = $ScannerBox/StatusLabel
@onready var confront_button: Button = $ScannerBox/ConfrontButton

func _ready() -> void:
	scanner_box.visible = false
	confront_button.visible = false

func show_message(msg: String) -> void:
	scanner_box.visible = true
	confront_button.visible = false
	status_label.text = msg
	
func show_scan(npcName: String, identity: String, max_hp: int, bpm: int) -> void:
		scanner_box.visible = true
		# in the future, make this scanner be an ability u have to unlock
		#or don't have unlimited usage of it
		#based on your level then scanner usage can increase
		
		#also add like a probability the scanner is wrong
		#and so that way we can add a game progression thing 
		#where you can update ur tech
		GameState.current_enemy_name = npcName
		GameState.current_enemy_identity = identity
		GameState.current_enemy_hp = max_hp
		
		if bpm == 0:
			status_label.text = "PULSE: 0 BPM - Possible demon"
			confront_button.visible = true
		#add npc name to the message
		elif bpm > 150: 
			status_label.text = "PULSE: " + str(bpm) + " BPM - Possible Anomaly"
			confront_button.visible = true
		else:
			status_label.text = "PULSE: " + str(bpm) + " BPM - Normal"
			confront_button.visible = false

func hide_scan() -> void:
	scanner_box.visible = false
	confront_button.visible = false

func _on_confront_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/BattleScene.tscn")
