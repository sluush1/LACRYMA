extends Node

var world: Array[Node] = []
var teer = 8
var upgrades = ["Veiled Lady"]
var maxhp = 600
var hp = maxhp
var speed = 10
var attack = 300
var mana = 10
signal end;

var speed = 10
var health = 600
var mana = 10
var attack = 300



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
	next.phil.health = hp
	end.emit()
	world.push_back(next)

func stopFighting():
	if world == []:
		return
	teer -= 1	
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
