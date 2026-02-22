class_name Coin
extends Area2D

func _physics_process(delta: float) -> void:
	translate(Vector2.LEFT * Player.the.speed * delta);

func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		body.get_coin();
		queue_free();
		return;
	print(body);
