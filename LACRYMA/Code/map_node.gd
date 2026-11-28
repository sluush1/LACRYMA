class_name MapNode
extends Resource

@export var mapLevel: int = 1
@export var layerIndex: int = 0
@export var column: int = 0
@export var position: Vector2
@export var outgoingEdges: Array[MapEdge] = []
@export var cleared: bool = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
