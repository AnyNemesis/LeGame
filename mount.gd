extends TileMapLayer

const DEATHFROMSPIKE = preload("res://death_from_spike.tscn")

var a = true
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _on_die_please():
	print("hello")
	var screen = DEATHFROMSPIKE.instantiate()
	get_tree().current_scene.add_child(screen)
	screen.died()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if a:
		for child in get_children():
			#print("lmao")
			if child.has_signal("die_please"):
				child.die_please.connect(_on_die_please)
				#print("lol")
		a=false;
	pass
