extends Marker2D

@export var npc_scene: PackedScene #drag in NPC tscn
@export var spawn_chance: float = 0.6 
@export var monster_chance: float = 0.25
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if randf() > spawn_chance:
		return 
	var rando = npc_scene.instantiate()
	rando.position = global_position
	rando.identity = "Auto"
	
	#even if it rolls auto could be disguised
	if monster_chance > randf():
		rando.is_hostile = true
		rando.npcName = "Street Anomaly"
	else:
		rando.is_hostile = false
		rando.npcName = "Passerby"
	get_parent().add_child.call_deferred(rando)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
