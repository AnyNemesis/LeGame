extends CanvasLayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func died():
	if has_node("VBoxContainer/time"):
		$VBoxContainer/time.text="your time: "+str($"../timekeeper".time).substr(0, 5);
	show()
	$VBoxContainer/Button.grab_focus()
	get_tree().paused=true
	



func _on_button_pressed() -> void:
	get_tree().paused=false
	get_tree().reload_current_scene.call_deferred()
	pass # Replace with function body.


func _on_final_body_entered(body: Node2D) -> void:
	died()
	pass # Replace with function body.
