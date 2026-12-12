extends Node2D
var select = true
var jekyll:	Tween
@export var stage: PackedScene;
@onready var tainer = $"Node2D"
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in 10:
		var newCon = stage.instantiate()
		add_child(newCon)
		newCon.tier = 9-i
		newCon.position = tainer.get_child(i).position
	Manage.end.emit()

	if !MapMusicManager.music_player.playing:
		MapMusicManager.music_player.play()
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func hyde():
	if jekyll:
		jekyll.kill()
	jekyll = create_tween().set_loops()
	jekyll.tween_method(hydePotion, 1.0, 0.0 ,1)
	jekyll.tween_method(hydePotion, 0.0, 1.0, 1)

func hydePotion(slurp: float):
	for i in get_children():
		if "tier" in i:
			if i.tier == Manage.teer:
				if is_instance_valid(i):
					i.sprite.modulate.a = slurp;

func syke():
	if jekyll:
		jekyll.kill()
	hydePotion(1.0)
