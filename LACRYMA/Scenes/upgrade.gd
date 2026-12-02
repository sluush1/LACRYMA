extends Node2D

@export var upgrades: Array[Resource] = []
@export var card: PackedScene;

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	upgrades.shuffle()# Replace with function body.
	for i in 3:
		var thing = upgrades.pop_front()
		card.instantiate()
		card.title.text = thing.title
		card.image = thing.pic
		card.desc = thing.desc
		card.global_position = 4

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
