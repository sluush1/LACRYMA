extends Node2D

var upgrades = Manage.upgradelist
@export var card: PackedScene;

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	upgrades.shuffle()# Replace with function body.
	for i in 3:
		var thing = upgrades.pop_front()
		var newCard = card.instantiate()
		add_child(newCard)
		newCard.title.text = thing.title
		newCard.image.texture = thing.pic
		newCard.desc.text = thing.desc
		newCard.myself = thing
		newCard.global_position = get_child(i).global_position - (newCard.size / 2.0)

	if !MapMusicManager.music_player.playing:
		MapMusicManager.music_player.play()
		

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
