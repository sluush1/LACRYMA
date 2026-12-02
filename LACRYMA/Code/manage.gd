extends Node

var world: Node = null;
var teer = 1
signal end;
signal ward;

@export var reeward: PackedScene;

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
	
func sceneChange(url: PackedScene):
	var tree = get_tree()
	world = tree.current_scene
	tree.root.remove_child(world)
	var sceneInstance = url.instantiate()
	#stuff here
	tree.root.add_child(sceneInstance)
	tree.current_scene = sceneInstance
	if sceneInstance == reeward:
		ward.emit()

func fight(battle: PackedScene, amt: int):
	var tree = get_tree();
	world = tree.current_scene
	tree.root.remove_child(world)
	var battle_instance = battle.instantiate()
	battle_instance.enemyAmount = amt
	tree.root.add_child(battle_instance)
	tree.current_scene = battle_instance

func stopFighting():
	if world == null:
		return
		
	var tree = get_tree()
	tree.current_scene.queue_free()
	tree.root.add_child(world)
	tree.current_scene = world
	world = null
	teer += 1
	end.emit()
	
func sceneBack():
	if world == null:
		return
	var tree = get_tree()
	tree.current_scene.queue_free()
	tree.root.add_child(world)
	tree.current_scene = world
	world = null
	teer += 1
