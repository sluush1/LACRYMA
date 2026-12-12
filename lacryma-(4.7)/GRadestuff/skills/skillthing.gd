extends Button
var title: String;
var button;
var value;
var dmg;
var stat;
var targets;
var battle;
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	battle = get_parent()
	 # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass



func _on_pressed() -> void:
	if await battle.tonPress(value):
		battle.togButtons(true)
		battle.ttext.text = "Select your attack target."
		if title == "Reap":
			var h = battle.phil.health
			var hp = clampi(int(battle.phil.health + (battle.phil.attack * dmg *.5)),0,Manage.maxhp)
			await battle.hurt(int(battle.phil.attack * dmg),targets)
			battle.phil.health = hp
			await battle.say("Kinoko reaped " + str(hp - h) + " health")
		elif title == "Harvest":
			var h = battle.phil.health
			var hp = clampi(battle.phil.health + battle.phil.attack, 0, Manage.maxhp)
			battle.phil.health = hp
			await battle.say("Kinoko healed " + str(hp - h) + " HP")
		elif title =="Gust":
			await battle.hurt(int(battle.phil.attack * dmg),battle.enemyAmount,stat)
		else:
			await battle.hurt(battle.phil.attack * dmg,targets,stat)
		
		battle.endTurn(battle.phil)
