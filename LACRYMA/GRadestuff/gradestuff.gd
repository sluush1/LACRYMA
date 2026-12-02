class_name GradeStuff
extends Resource

@export var title: String
@export var pic: Texture2D
@export var desc: String
@export var damageTake: int = 1
@export var damageGive: int = 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func apply(target):
	pass
