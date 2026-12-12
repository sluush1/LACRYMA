extends Sprite2D
var twen: Tween
var map
var tier = 9;

@export var battle: PackedScene
@export var reward: PackedScene


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	Manage.end.connect(_on_manage_end) # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if tier == 0:
		texture = load("res://Art/Map//boss.png")
	
func hyde():
	if twen:
		twen.kill()
	
	twen = create_tween().set_loops();
	twen.tween_property(self, "modulate:a",0.0,1.0)
	twen.tween_property(self, "modulate:a", 1.0,1.0)
	
func jekyll():
	if twen:
		twen.kill()
	modulate.a = 1.0
	


func _on_area_2d_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if Manage.teer == tier:
			if tier != 9:
				Manage.sceneChange(reward)
				await Manage.end
			Manage.fight(battle,tier)
		
func _on_manage_end():
	jekyll()
	if Manage.teer == tier:
		hyde()
