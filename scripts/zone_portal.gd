extends Area2D

@export var target_zone_name: String = "SubwayStation"
@export var target_scene_path: String = "res://scenes/SubwayStation.tscn"
@export var new_zone_danger: int = 2

func _on_body_entered(body: Node2D) -> void:
	if body.name != "Player":
		return
	
	if target_zone_name in GameState.unlocked_zones:
		GameState.current_zone = target_zone_name
		GameState.zone_danger = new_zone_danger
		get_tree().call_deferred("change_scene_to_file", target_scene_path)
	else:
		var hud = get_tree().current_scene.get_node("ScannerHUD")
		hud.show_message("AREA LOCKED (" + target_zone_name + " requires clearance.")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
