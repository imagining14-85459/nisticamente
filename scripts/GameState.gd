extends Node
# NEW CHANGE, i didnt want to hardcode states
# Bc of all the lore I plan to do I need to do global progression variables
# in this one autoload script

var currency: int = 0
var player_level: int = 1
var scanner_tier: int = 1 # tier 1 tech, equivalent to a middle school chromebook
var scanner_charges: int = 3 # necessary to prevent scanning everyone/everything
# NEEDED: SHOULD ADD LOGIC TO SCAN YOUR AREA TOO
var max_scanner_charges: int = 3

# WORLD and different district unlocks
var unlocked_zones: Array[String] = ["Downtown", "SubwayStation"]
var current_zone: String = "Downtown"
var zone_danger: int = 1 # Higher danger = higher chance NPCs are gods/demon
var completed_quests: Array[String] = []

# DATA for active encounters
var current_enemy_name: String = ""
var current_enemy_identity: String = ""
var current_enemy_hp: int = 100
