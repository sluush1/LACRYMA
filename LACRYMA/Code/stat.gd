extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

	if !MapMusicManager.music_player.playing:
		MapMusicManager.music_player.play()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_health_pressed() -> void:
	Manage.health -= 50 # Replace with function body.
	Manage.sceneBack(2)

func _on_mana_pressed() -> void:
	Manage.mana -= 2 # Replace with function body.
	Manage.sceneBack(2)

func _on_attack_pressed() -> void:
	Manage.attack -= 50 # Replace with function body.
	Manage.sceneBack(2)

func _on_speed_pressed() -> void:
	Manage.speed -= 1 # Replace with function body.
	Manage.sceneBack(2)
