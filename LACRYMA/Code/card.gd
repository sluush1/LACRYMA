extends Button

@onready var image = $"TextureRect"
@onready var title = $"Label"
@onready var desc = $"RichTextLabel"
var myself;
var skill = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_pressed() -> void:
	if !skill:
		Manage.upgrades.append(title.text)
		Manage.upgradelist.erase(myself)
		Manage.sceneBack(2) # Replace with function body.
	else:
		Manage.skills.append(title.text)
		Manage.skilllist.erase(myself)
		Manage.sceneBack(2)
