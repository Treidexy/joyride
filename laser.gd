class_name Laser
extends Area2D

var rot_speed: float = TAU / 3;

func _physics_process(delta: float) -> void:
	rotate(-rot_speed * delta);
	
	translate(Vector2.LEFT * Player.the.speed * delta);

func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		body.get_hit();
		return;
	print(body);
