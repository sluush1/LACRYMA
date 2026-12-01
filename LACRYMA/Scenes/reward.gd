extends Node2D
var reward = ["skill","upgrade","stat"]
var opt1;
var opt2;

@onready var one = $"opt1"
@onready var two = $"opt2"
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Manage.ward.connect(_on_start) # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("thing"):
		_on_start()

func _on_start():
	reward.shuffle()
	opt1 = reward[0]
	opt2 = opt1
	while opt2 == opt1:
		reward.shuffle()
		opt2 = reward[2]
	one.text = opt1
	two.text = opt2
