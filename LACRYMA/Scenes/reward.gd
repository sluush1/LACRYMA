extends Node2D

var opt1;
var opt2;

@onready var one = $"opt1"
@onready var two = $"opt2"

@export var skill: PackedScene;
@export var upgrade: PackedScene;
@export var stat: PackedScene;

var reward = ["skill","upgrade","stat"]
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Manage.ward.connect(_on_start) # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("thing"):
		_on_start()

func _on_start():
	reward.shuffle()
	opt1 = reward[0]
	opt2 = reward[1]
	one.text = opt1
	two.text = opt2





func _on_opt_1_pressed() -> void:
	Manage.sceneChange(get(opt1)) # Replace with function body.


func _on_opt_2_pressed() -> void:
	Manage.sceneChange(get(opt2)) # Replace with function body.
