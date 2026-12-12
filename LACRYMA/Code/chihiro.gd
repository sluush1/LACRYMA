extends Node2D
@onready var hp = $HPLabel
@onready var sprite = $Sprite2D
@onready var poisonLabel = $Poison
@onready var vitalizeLabel = $Vitalize

const off = 1.1
const nombre = "Chihiro";
var attack = 20;
var speed = 8;
var health = 367;
var meter = 0
var stats = []
var poison;
var vitalized;
var playerTurn;
var battle: Node = null;
const HOVER_COLOR := Color(off, off, off, 1.0)
const NORMAL_COLOR := Color(1.0, 1.0, 1.0, 1.0)
var selectable;
var death = false;
const level = 2;

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	battle.enemyAmount = 1;
	show() # Replace with function body.
	battle.enemyAmount = 1
	vitalized = false
	poison = 0



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if is_instance_valid(hp):
		hp.word = health
	if vitalized:
		vitalizeLabel.text = "+"
	else:
		vitalizeLabel.text = ""
	if poison:
		poisonLabel.text = str(poison)
	else:
		poisonLabel.text = ""



func _on_area_2d_mouse_entered() -> void:
	if selectable:
		sprite.modulate = HOVER_COLOR



func _on_area_2d_mouse_exited() -> void:
	if battle.currentTurn != self:
		sprite.modulate = NORMAL_COLOR# Replace with function body.

func turn():
	meter = 0;
	battle.eHurt(self, battle.phil)

func _on_area_2d_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if selectable:
			selectable = false
			battle.targets.append(self)
			battle.idk()
			
func dead():
	if !death:
		hide();
		death = true
		battle.EnemyList.erase(self)
		battle.enemyAmount -= level;
		queue_free()
		if battle.tainer.get_child_count() <= 0:
			battle.win();

func hyde():
	var ftween := create_tween().set_loops();
	ftween.tween_property(self, "modulate:a",0.0,1.0)
	ftween.tween_property(self, "modulate:a", 1.0,1.0)
	
