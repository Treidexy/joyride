class_name Player
extends CharacterBody2D

static var the: Player;

@export var score_label: RichTextLabel;
@export var death_screen: CanvasLayer;

var gravity: float = 575;
var jet_accel: float = 1800;
var max_yspeed: float = 250;
var base_speed: float = 60;
var speed: float = base_speed;
var speed_inc: float = 0.032;
var ded: bool = false;

var score: int = 0;

func _init() -> void:
	the = self;

func _physics_process(delta: float) -> void:
	speed += speed_inc;
	velocity.y += gravity * delta;
	
	if not ded and Input.is_key_pressed(KEY_SPACE):
		velocity.y -= jet_accel * delta;
	
	if abs(velocity.y) > max_yspeed:
		velocity.y = sign(velocity.y) * max_yspeed;
	move_and_slide();

func reset():
	score = 0;
	score_label.text = '$' + str(score);
	speed = base_speed;
	ded = false;

func get_hit():
	speed = 0;
	ded = true;
	death_screen.show();

func get_coin():
	score += 1;
	score_label.text = '$' + str(score);
