extends Node

var world: Node = null;
var map_layers: Array[Array] = []
var current_node: MapNode = null
var pending_combat_level: int = 1
var pending_rewards: Array[RewardType] = []
enum RewardType {
	SKILL, UPGRADE, STAT
}



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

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
	
func has_active_map() -> bool:
	return not map_layers.is_empty()
	
func start_new_run(generated_layers: Array[Array]) -> void:
	map_layers = generated_layers
	current_node = map_layers[0][0]
	current_node.is_cleared = true

func travel_to(edge: MapEdge) -> void:
	pending_rewards = edge.rewards.duplicate()
	pending_combat_level = edge.target_node.combat_level
	current_node = edge.target_node
	current_node.is_cleared = true
	
	var reward_names: Array[String] = []
	for r in pending_rewards:
		reward_names.append(RewardType.keys()[r])
		
	print("Combat Lv ", pending_combat_level, " | Rewards (", pending_rewards.size(), "): ", ", ".join(reward_names))
	# Replace with your combat scene transition when ready:
	# get_tree().change_scene_to_file("res://combat/combat_scene.tscn")
