extends Button
var battle;
var button;
var value = 2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_pressed() -> void:
	if await battle.tonPress(value):
		battle.togButtons(true)
		battle.ttext.text = "Select your attack target."
		battle.hurt(battle.phil.attack * .75, 1, "burned") 
