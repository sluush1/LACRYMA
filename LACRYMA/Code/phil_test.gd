extends Sprite2D

@onready var buton = $"../basicButton"
@onready var hp = $"../philHP"
@onready var mp = $"../mana"
@onready var bleedLabel = $"../bleed"
@onready var poisonLabel = $"../poison"


var speed;
var health;
var meter = 0;
var attack;
var battle;
var nombre = "Kinoko"
var stats = []
var mana;
var bleed;
var poison;
var maxhp = Manage.maxhp

var playerTurn;
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	speed = Manage.speed
	attack = Manage.attack
	if Manage.upgrades.has("Blue Pinkgill") and Manage.health < Manage.maxhp:
		health = Manage.health
	else: 
		health = Manage.maxhp
	mana = Manage.mana # Replace with function body.
	bleed = 0
	poison = 0


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	hp.text = str(health);
	mp.text = str(mana)
	if bleed:
		bleedLabel.text = str(bleed)
	else:
		bleedLabel.text = ""
	if poison:
		poisonLabel.text = str(poison)
	else:
		poisonLabel.text = ""
	
func turn():
	meter = 0;
	battle.ttext.text = ""
	
	if Manage.upgrades.has("Veiled Lady"):
		if !randi_range(0,7):
			await battle.say("Kinoko's turn was skipped")
			battle.determineMeter()
			return
	battle.togButtons(false)
func dead():
	if !Manage.upgrades.has("Scarlet Pouch"):
		if Manage.teer != 0:	
			await battle.say("You Lose")
			get_tree().quit()
		else:
			await battle.say("You Win!")
			get_tree().quit()
	else:
		Manage.upgrades.erase("Scarlet Pouch")
		Manage.maxhp = roundi(Manage.maxhp * 0.75)
		health = Manage.maxhp
		await battle.say("Kinoko was revived")
		
