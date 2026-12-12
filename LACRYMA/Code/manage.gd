extends Node
@export var upgradelist: Array[Resource] = []
@export var skilllist: Array[Resource] = []

var world: Array[Node] = []
var teer = 9
var upgrades = []
var skills = ["Smite"]
var maxhp = 600
var health = maxhp
var speed = 8
var attack = 250
var mana = 10
signal end;


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
	
func sceneChange(url: PackedScene, hide: bool = true):
	var top: Node = world.back() if not world.is_empty() else get_tree().current_scene
	if top:
		if world.is_empty():
			world.push_back(top)
		top.process_mode = Node.PROCESS_MODE_DISABLED
		if hide and top is CanvasItem:
			top.hide()
	var next: Node = url.instantiate()
	get_tree().root.add_child(next)
	world.push_back(next)
	if !MapMusicManager.music_player.playing:
		MapMusicManager.music_player.play()
func fight(battle: PackedScene, amt: int):
	var top: Node = world.back() if not world.is_empty() else get_tree().current_scene
	if top:
		if world.is_empty():
			world.push_back(top)
		top.process_mode = Node.PROCESS_MODE_DISABLED
		top.hide()
	var next: Node = battle.instantiate()
	next.enemyAmount = amt
	get_tree().root.add_child(next)
	end.emit()
	world.push_back(next)

func stopFighting():
	if world == []:
		return
	teer -= 1
	maxhp -= 40
	sceneBack()
	
	
	
func sceneBack(amt = 1):
	var valid:int = clampi(amt,1,world.size()-1)
	for i in range(valid):
		var top: Node = world.pop_back()
		top.queue_free()
	var resumed_scene: Node = world.back()
	resumed_scene.process_mode = Node.PROCESS_MODE_INHERIT
	if resumed_scene is CanvasItem:
		resumed_scene.show()
	end.emit()
	if !MapMusicManager.music_player.playing:
		MapMusicManager.music_player.play()
	
