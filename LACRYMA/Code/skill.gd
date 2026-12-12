extends Node2D
@onready var one = $"Card"
@onready var two = $"Card2"
@export var options = Manage.skilllist

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	options.shuffle()
	one.image.texture = null
	one.title.text = options[0].title
	one.desc.text = options[0].desc
	one.myself = options[0]
	one.skill = true
	two.image.texture = null
	two.title.text = options[1].title
	two.desc.text = options[1].desc
	two.myself = options[1]
	two.skill = true
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
