extends Node2D

# to change to real art later then replace _make_tileset() and _paint() with 
#the real TileSet, dn swap the ColorRects in NPC.tscn and Player.tscn for sprites
#rn they are just Godot icon svg...not colorects...so thats the next few hours of work cut out.
const PLAYER_SCENE := preload("res://scenes/Player.tscn")
const NPC_SCENE := preload("res://scenes/NPC.tscn")
const PORTAL_SCENE := preload("res://scenes/TechKiosk.tscn")
const HUD_SCENE := preload("res://scenes/ScannerHUD.tscn")
const SPAWNER_SCROPT := preload("res://scripts/crowd_spawner.gd")

const T_FLOOR_A := 0 
const T_FLOOR_B := 1 
const T_WALL := 2
const T_ROAD := 3

var zone: String
var data: Dictionary
var player: CharacterBody2D

func _ready() -> void:
	zone = GameState.current_zone
	data = Db.DISTRICTS[zone]
	GameState.zone_danger = data.danger
	GameState.ui_lock = false
	
	#needed functions
	_build_backdrop()
	_build_tilemap()
	_build_walls()
	var portals := _build_portals()
	_build_kiosk()
	_build_npcs()
	_build_spawners()
	_build_player(portals)
	add_child(HUD_SCENE.instantiate())
	GameState.toast("- %s -" % data.label)
	
func _build_backdrop() -> void: 
	var bg := ColorRect.new()
	bg.color = data.backdrop
	bg.position = Vector2(-1000, -1000)
	bg.size = Db.MAP_PX + Vector2(2000, 2000)
	bg.z_index = -20
	add_child(bg)
	
	#placeholder tilemap for now; tbh some AI Usage here.
func _make_tileset() -> TileSet:
	var s := Db.TILE
	var img := Image.create(s * 4, s, false, Image.FORMAT_RGBA8)
	var cols := [Color(0.86, 0.86, 0.86), Color(0.80, 0.80, 0.80), Color(0.28, 0.28, 0.32), Color(0.62, 0.62, 0.66)]
	for i in 4:
		for x in s:
			for y in s:
				var edge := x == 0 or y == 0
				var c: Color = cols[i]
				img.set_pixel(i * s + x, y, c.darkened(0.15) if edge else c)
	var src := TileSetAtlasSource.new()
	src.texture = ImageTexture.create_from_image(img)
	src.texture_region_size = Vector2i(s, s)
	for i in 4:
		src.create_tile(Vector2i(i, 0))
	var ts := TileSet.new()
	ts.tile_size = Vector2i(s, s)
	ts.add_source(src, 0)
	return ts

func _build_tilemap() -> void:
	var layer := TileMapLayer.new()
	layer.name = "FloorLayer"
	layer.tile_set = _make_tileset()
	layer.modulate = data.floor          # the district's distinct floor colour
	layer.z_index = -10
	add_child(layer)
	for x in Db.MAP_TILES.x:
		for y in Db.MAP_TILES.y:
			layer.set_cell(Vector2i(x, y), 0, Vector2i(T_FLOOR_A if (x + y) % 2 == 0 else T_FLOOR_B, 0))
	for r: Rect2i in data.roads:
		for x in range(r.position.x, r.end.x):
			for y in range(r.position.y, r.end.y):
				layer.set_cell(Vector2i(x, y), 0, Vector2i(T_ROAD, 0))
	for r: Rect2i in data.blocks:
		for x in range(r.position.x, r.end.x):
			for y in range(r.position.y, r.end.y):
				layer.set_cell(Vector2i(x, y), 0, Vector2i(T_WALL, 0))
	# border
	for x in Db.MAP_TILES.x:
		layer.set_cell(Vector2i(x, 0), 0, Vector2i(T_WALL, 0))
		layer.set_cell(Vector2i(x, Db.MAP_TILES.y - 1), 0, Vector2i(T_WALL, 0))
	for y in Db.MAP_TILES.y:
		layer.set_cell(Vector2i(0, y), 0, Vector2i(T_WALL, 0))
		layer.set_cell(Vector2i(Db.MAP_TILES.x - 1, y), 0, Vector2i(T_WALL, 0))

func _build_walls() -> void:
	var t := float(Db.TILE)
	for r: Rect2i in data.blocks:
		_add_wall(Rect2(Vector2(r.position) * t, Vector2(r.size) * t))
	var w: float = Db.MAP_PX.x
	var h: float = Db.MAP_PX.y
	_add_wall(Rect2(0, 0, w, t))
	_add_wall(Rect2(0, h - t, w, t))
	_add_wall(Rect2(0, 0, t, h))
	_add_wall(Rect2(w - t, 0, t, h))

func _add_wall(rect: Rect2) -> void:
	var body := StaticBody2D.new()
	var shape := CollisionShape2D.new()
	var rs := RectangleShape2D.new()
	rs.size = rect.size
	shape.shape = rs
	body.position = rect.position + rect.size / 2.0
	body.add_child(shape)
	add_child(body)

func _build_portals() -> Array[Node]:
	var list: Array[Node] = []
	for p: Dictionary in data.portals:
		var portal := PORTAL_SCENE.instantiate()
		portal.target_zone_name = p.to 
		portal.size = p.size
		portal.position = p.pos 
		add_child(portal)
		list.append(portal)
	return list

func _build_kiosk() -> void:
	if data.has("kiosk"):
		var k := KIOSK_SCENE.instantiate()
		k.position = data.kiosk
		add_child(k)

func _build_npcs() -> void:
	for id: String in data.npcs:
		var d: Dictionary = Db.NPCS[id]
		var npc := NPC_SCENE.instantiate()
		npc.npc_id = id
		npc.position = d.pos
		add_child(npc)

func _build_spawners() -> void:
	var i := 0
	for pos: Vector2 in data.spawners:
		var m := Marker2D.new()
		m.set_script(SPAWNER_SCRIPT)
		m.name = "CrowdSpawner%d" % i  
		m.position = pos 
