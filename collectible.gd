extends CanvasLayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



func died():
	show()
	$VBoxContainer/Button.grab_focus()
	get_tree().paused=true
	



func _on_button_pressed() -> void:
	get_tree().paused=false
	hide()
	pass # Replace with function body.
	

	


func _on_collectible_body_entered(body: Node2D) -> void:
	died()
	pass # Replace with function body.


func _on_collectible_2_body_entered(body: Node2D) -> void:
	died()
	pass # Replace with function body.
