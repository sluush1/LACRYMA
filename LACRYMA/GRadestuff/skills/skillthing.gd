extends Button
var title;
var button;
var value;
var dmg;
var stat;
var targets;
var battle;
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	battle = get_parent() # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass



func _on_pressed() -> void:
	if title == "Reap":
		await battle.hurt(int(battle.phil.attack * dmg),targets)
		battle.phil.health += int(battle.phil.attack * dmg)
		await battle.say("Kinoko reaped " + str(int(battle.phil.attack * dmg)) + " health")
	else:
		await battle.hurt(battle.phil.attack * dmg,targets,stat)
	
	battle.endTurn(battle.phil)
