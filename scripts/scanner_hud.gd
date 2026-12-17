extends CanvasLayer

@onready var scanner_box: Panel = $ScannerBox
@onready var status_label: Label = $ScannerBox/StatusLabel

func _ready() -> void:
	scanner_box.visible = false

func show_scan(npcName: String, bpm: int) -> void:
		scanner_box.visible = true
		# in the future, make this scanner be an ability u have to unlock
		#or don't have unlimited usage of it
		#based on your level then scanner usage can increase
		
		#also add like a probability the scanner is wrong
		#and so that way we can add a game progression thing 
		#where you can update ur tech
		if bpm == 0:
			status_label.text = "PULSE: 0 BPM - Possible demon"
		#add npc name to the message
		elif bpm > 150: 
			status_label.text = "PULSE: " + str(bpm) + " BPM - Possible Anomaly"
		#somehow need to randomize heartbeat
		else:
			status_label.text = "PULSE: " + str(bpm) + " BPM - Normal"

func hide_scan() -> void:
	scanner_box.visible = false
