extends Area2D

const FELL = preload("res://fell_off_the_world.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	var screen = FELL.instantiate()
	get_tree().current_scene.add_child(screen)
	screen.show()
	pass # Replace with function body.
