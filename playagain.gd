extends Button

@export var death_screen: CanvasLayer;

func _on_pressed() -> void:
	Player.the.reset();
	for child in Spawner.the.get_children():
		child.queue_free();
	death_screen.hide();
