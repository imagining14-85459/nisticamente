extends Node
# Db is for autoloading static game data

const TILE := 32
const MAP_TILES := Vector2i(40, 24)
const MAP_PX := Vector2(1280, 768)

#placeholders; gameplay still up in the air
const ELEMENTS := {
	"binding": {"name": "Binding", "color": Color("bca089ff")},
	"astral": {"name": "Astral", "color": Color("7fd6ff")},
	"ember": {"name": "Ember", "color": Color("ff8a4c")},
	"volt": {"name": "Volt", "color": Color("ffe84c")},
	"tech": {"name": "Tech", "color": Color("9be28a")},
}

#Weaknesses variable (enempy type -> element -> dmg multiplier)
const AFFINITY := {
	"Demon": {"binding": 1.5, "ember": 0.5},
	"God": {"astral": 1.5, "tech": 0.5},
	"Touched": {"astral": 1.25, "binding": 0.75},
	"Machine": {"volt": 1.5, "tech": 1.25, "binding":0.5},
	"Mortal": {"tech": 1.25, "ember": 1.25, "astral": 0.75},
}

static func mult(type_name: String, element: String) -> float:
	var row: Dictionary = AFFINITY.get(type_name, {})
	return float(row.get(element, 1.0))

static func affinity_text(type_name: String) -> String:
	var row: Dictionary = AFFINITY.get(type_name, {})
	var weak: Array[String] = []
	var res: Array[String] = []
	for el: String in row:
		var label: String = ELEMENTS[el].name
		if row[el] > 1.0:
			weak.append("%s x%s" % [label, row[el]])
		elif row[el] < 1.0:
			res.append("%s x%s" % [label, row[el]])
	return "Weak: %s | Resists: %s" % [", ".join(weak)] if weak.size() > 0 else "-", ", ".join(res) if res.size() > 0 else "-"]
g]


const STATUS := {
	"burn": {"name": "Burn", "turns": 3, "enemy_dot": 8, "player_plague": 4},
	"stun": {"name": "Stun", "turns": 1},
	"bind": {"name": "Bind", "turns": 3, "mult": 0.6},
}

const SKILLS := {
	"binding_sigil": {"name": "Binding Sigil", "element": "binding", "cost": 8, "power": 1.0,
	"desc": "clean astral damage, worst on God "},
	"astral_lance": {"name": "Astral Lance", "element": "astral", "cost": 8, "power": 1.0, "desc": "Clean astral damage. Gods hate it."},
	#add more skills after making district.tscn
}
#will add more tech later 
const TECH := {
	"emp_charge": {"name": "EMP Charge", "kind": "damage", "element": "volt", "power": 1.6, "status": "stun", "desc": "Heavy volt damage + Stun. recks machines"},
	"bang": {"name": "Bang", "kind": "stun_all", "desc": "Stuns every enemy."}
	}

#uncommentate
# const COMPANIONS
#const ENEMY_MOVES
#const ENEMY_TYPES
#const ENCOUNTERS
# const DISTRICTS
# const NPCs
# const PASSERBY_LINES
# const CLUES
# const CODEX (tech lore stuff)
# const INTRO_PAGES (intro cutscene)
