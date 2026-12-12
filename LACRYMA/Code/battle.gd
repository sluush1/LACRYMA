extends Node2D
@onready var phil = $"PhilTEST"
@onready var ttext = $"terminalText"
@onready var attack = $"basicButton"
@onready var tainer = $"enemyContainer"
@onready var turnLabel = $"turnLabel"
@onready var spawnPoints: Node = $enemySpawn
@onready var storage = $"storageButton"

@export var mush: PackedScene
@export var shroom: PackedScene
@export var pho: PackedScene
@export var boss: PackedScene


@export var button: PackedScene

var jekyll : Tween;
var mx = 100;
var select = false;
var enemyAmount = 9;
var highestSpeed
var EnemyList =[];
var enemyTurn =[]
var targets = [];
var skills = [];
var mostMeter;
var names_only;
var currentTurn;
var level = 1;
var q = 0
var qi = 0
var d = false
var c = false
var cc;
var turnNum = 0;

#Violet Pouch Variables
var pouchThreshold;
var pouchVolatile = true;

#Status Effect Colors
var burned = Color(1.0, 0.647, 0.0, 1.0)
var vitalized = Color(0,1,0,1)
var poison = Color("a71faf")

signal interact;
signal selected;
		
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	togButtons(true)
	pouchThreshold = phil.health
	MapMusicManager.music_player.stop()
	var list = [shroom,mush,pho,shroom,mush,pho,shroom,mush,pho]
	ttext.text = "";
	if Manage.teer != 0:
		while q < enemyAmount:
			var new_enemy = list[randi_range(0,list.size()-q-1)].instantiate()
			if q + new_enemy.level <= enemyAmount:
				EnemyList.append(new_enemy)
				tainer.add_child(new_enemy)
				new_enemy.battle = self;
				new_enemy.position = spawnPoints.get_child(qi).position
				q += new_enemy.level
				qi += 1
	else:
		var chihiro = boss.instantiate()
		tainer.add_child(chihiro)
		EnemyList.append(chihiro)
		chihiro.position = spawnPoints.get_child(2).position
		chihiro.battle = self
	for i in clampi(Manage.skills.size(),0,4):
		var newSkill = button.instantiate()
		var sk = load("res://Resources/Rewards/skills/" + Manage.skills[i].to_lower().replace(" ","_")+".tres")
		add_child(newSkill)
		newSkill.title = sk.title
		newSkill.text = sk.title
		newSkill.value = sk.value
		newSkill.dmg = sk.dmg
		newSkill.targets = sk.targets
		newSkill.stat = sk.stat
		newSkill.position = storage.get_child(i).position
		newSkill.hide()
	for child in get_children():
		if "battle" in child:
			child.battle = self
	EnemyList.append(phil);
	await Manage.end
	await say("Battle Start")
	determineMeter()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	MapMusicManager.music_player.stop()



func turn(ent) -> void:
	turnLabel.hide()
	currentTurn = ent;
	ent.turn();

func _on_basic_button_pressed() -> void:
	togButtons(true)
	ttext.text = "Select your attack target."
	if phil.mana < Manage.mana:
		phil.mana += 1
	await hurt(phil.attack, 1)
	endTurn(phil)
	
	
func determineMeter() -> void:
	enemyTurn.clear()
	while EnemyList.any(func(enemy): return enemy.meter < mx):
		for i in EnemyList.size():
			EnemyList[i].meter += EnemyList[i].speed
	for i in EnemyList.size():
		if EnemyList[i].meter >= mx:
			enemyTurn.append(EnemyList[i])
	enemyTurn.shuffle()
	enemyTurn.sort_custom(func(a,b): 
		if a.meter == b.meter:
			return a.speed < b.speed;
		return a.meter > b.meter);
	turn(enemyTurn.pop_front())


	
func hurt(atk, amount: int, stat = null):
	var atkMult
	#atk = roundi(atk)
	setvar("selectable", true)
	hyde()
	if tainer.get_child_count() >= amount:
		for i in amount:
			await selected
	else:
		for i in tainer.get_child_count():
			await selected
	setvar("selectable", false)
	syke()
	for i in targets.size():
		
		atkMult = 1
		
		#Amethyst Deceiver
		if Manage.upgrades.has("Amethyst Deceiver"):
			if !randi_range(0,3):
				atkMult *= 0.5
				say("Kinoko was deceived")
				await interact
				
		#Devil's Fingers
		if Manage.upgrades.has("Devil's Fingers"):
			if targets[i].stats.has("burned"):
				atkMult *= 1.5
			else:
				atkMult *= (1/1.3)
				
		var damage = roundi(atk * atkMult)
		targets[i].health -= damage
		say("Kinoko dealt " + str(damage) + " damage to " + targets[i].nombre)
		await interact
		
		if targets[i].health <= 0:
			say(targets[i].nombre + " is dead")
			dead(targets[i])
			await interact
		elif stat != null and stat != "":
			targets[i].stats.append(stat)
			if stat == "poison":
				targets[i].poison += 1
			if stat == "vitalized":
				targets[i].vitalized = true
			if stat == "burned":
				statcolor(stat, targets[i]);
			say(targets[i].nombre + " is " + stat)
			await interact
			
			#Lattice Stinkhorn
			if Manage.upgrades.has("Lattice Stinkhorn"):
				phil.stats.append("poison")
				#statcolor("poison",phil)
				phil.poison += 1
				await say("Kinoko was poisoned")
				
	turnNum += 1
	targets.clear()



func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("something"):
		interact.emit()

func say(words):
	if attack.visible:
		togButtons(true)
		ttext.text = words;
		await interact
	else:
		ttext.text = words;
		await interact

func win():
	if Manage.teer != 0:
		turnLabel.hide()
		ttext.text = "You Win!"
		togButtons(true)
		await interact
		if Manage.upgrades.has("Blue Pinkgill"):
			Manage.health = phil.health
		Manage.stopFighting()
	else:
		await say("You Lose")
		get_tree().quit()

func setvar(vb,value):
	for i in tainer.get_children():
		i.set(vb, value)

func idk():
	selected.emit()
	
func hyde():
	if jekyll:
		jekyll.kill()
	jekyll = create_tween().set_loops()
	jekyll.tween_method(hydePotion, 1.0, 0.0 ,1)
	jekyll.tween_method(hydePotion, 0.0, 1.0, 1)

func hydePotion(slurp: float):
	for i in targets:
		if is_instance_valid(i):
			i.sprite.modulate.a = slurp;

func syke():
	if jekyll:
		jekyll.kill()
	hydePotion(1.0)
	
func togButtons(h):
	for i in get_children():
		if "button" in i:
			if h:
				i.hide()
			else:
				i.show()
func statcolor(stat, target):
	target.hp.add_theme_color_override("font_color", get(stat))

func endTurn(ent):
	var burnValue = randi_range(20,100)
	var vitValue = randi_range(20, 100)
	vitValue = ent.maxhp - ent.health if ent.health + vitValue > ent.maxhp else vitValue
	if ent.stats.has("poison"):
		var h = int(Manage.maxhp * (float(ent.stats.count("poison"))/50.0))
		ent.health -= h
		await say(ent.nombre + " took " + str(h) + " damage from poison")
		if ent.health <= 0:
			say(ent.nombre + " is dead.")
			dead(ent)
			await interact
			if tainer.get_child_count() > 0 and phil.health > 0:
				determineMeter()
	if ent.stats.has("burned"):
		ent.health -= burnValue;
		say(ent.nombre + " took " + str(burnValue) + " damage from burned")
		await interact
		if ent.health <= 0:
			say(ent.nombre + " is dead.")
			dead(ent)
			await interact
			if tainer.get_child_count() > 0 and phil.health > 0:
				determineMeter()
	if is_instance_valid(ent):
		if ent.stats.has("vitalized"):
			ent.health += vitValue 
			say(ent.nombre + " healed " + str(vitValue) + " from vitalized")
			await interact
		if tainer.get_child_count() > 0 and phil.health > 0:
			determineMeter()
	
func addSkill():
	pass
	
func dead(ent):
	if ent == phil:
		phil.dead()
	else:
		EnemyList.erase(ent)
		ent.queue_free()
		if tainer.get_child_count()-1 <= 0:
			win();
#func await and or var class in true false null self signal const self enum 
#int String bool Node Node2D Node3D float PackedScene Array Button Label Color ColorRect Sprite2D Marker2D 

#Enemy Attacks
func eHurt(attacker, target, stat = null):
	var atkMult = 1
	
	#Bioluminescent Fungus
	if Manage.upgrades.has("Bioluminescent Fungus"):
		if !randi_range(0,3):
			atkMult *= 2
			say("The enemy dealt extra damage")
			await interact
			
	if Manage.upgrades.has("Cordyceps Militaris"):
		var cordMult = pow(1.1, turnNum)
		atkMult *= cordMult
			
	#Devil's Cigar
	if Manage.upgrades.has("Devil's Cigar"):
		if attacker.stats.has("burned"):
			atkMult *= (1/1.3)
		if !randi_range(0,4):
			if !target.stats.has("burned"):
				target.stats.append("burned")
				statcolor("burned", target)
				say("The Devil's Cigar burned you")
				await interact
			
	#Handle Bleed Damage
	atkMult *= (1 + (float(phil.stats.count("bleed"))/15.0))
	
	#Bleeding Tooth
	if Manage.upgrades.has("Bleeding Tooth"):
		phil.stats.append("bleed")
		phil.bleed += 1
		
	#Apply Damage
	var damage = attacker.attack * atkMult
	target.health -= damage;
	target.health = roundi(target.health)
	attacker.sprite.modulate = Color(1,0.8,0.8,1)
	say(attacker.nombre + " dealt " + str(int(damage)) + " damage to " + target.nombre)
	await interact
	
	#Violet Pouch
	if Manage.upgrades.has("Violet Pouch"):
		if target.health < pouchThreshold / 2 and pouchVolatile and target.health > 0:
			for i in EnemyList.size() - 1:
				EnemyList[i].stats.append("vitalized")
				EnemyList[i].vitalized = true
			pouchVolatile = false
			say("Your violet pouch is releasing spores!")
			await interact
	
	#Apply Status Effects
	if stat != null:
		target.stats.append(stat)
		say(target.nombre + " is now " + stat)
		await interact
		
	attacker.sprite.modulate = Color(1,1,1,1)
	
	#Handle Death
	if target.health <= 0:
		say(target.nombre + " is dead")
		await target.dead()
		await interact
	endTurn(attacker);
	
func tonPress(val) -> bool:
	if phil.mana >= val:
		phil.mana -= val
		if Manage.upgrades.has("Brain Mushroom"):
			phil.health -= 10 * val
			togButtons(true)
			await say("The brain mushroom hurt you")
			togButtons(false)
			if phil.health <= 0:
				await phil.dead()
				return false
		return true
	else:
		togButtons(true)
		await say("Not enough mana")
		togButtons(false)
		ttext.text = ""
		return false
