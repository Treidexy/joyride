class_name Spawner;
extends Node

static var the: Spawner;

var laser_prefab: PackedScene = preload("res://laser.tscn");
var coin_prefab: PackedScene = preload("res://coin.tscn");

var spawny_range: float = 150;
var spawnx: float = 400;
var spawn_laser_time_range: Vector2 = Vector2(1, 5);
var spawn_coin_time_range: Vector2 = Vector2(0.5, 2);

func _ready() -> void:
	the = self;
	spawn_laser_loop();
	spawn_coin_loop();

func spawn_laser_loop():
	while true:
		var laser: Laser = laser_prefab.instantiate();
		laser.position.y = randi_range(-spawny_range, spawny_range);
		laser.position.x = spawnx;
		laser.rot_speed = randf_range(TAU / 3, TAU / 4) * randi_range(-1, 1);
		laser.rotation = randf_range(0, TAU);
		laser.scale.x *= randf_range(1, 2);
		add_child(laser);
		await get_tree().create_timer(randf_range(spawn_laser_time_range.x, spawn_laser_time_range.y) * Player.the.base_speed / Player.the.speed, true, true).timeout;

func spawn_coin_loop():
	while true:
		var coin: Coin = coin_prefab.instantiate();
		coin.position.y = randi_range(-spawny_range, spawny_range);
		coin.position.x = spawnx;
		add_child(coin);
		await get_tree().create_timer(randf_range(spawn_coin_time_range.x**2, spawn_coin_time_range.y**2)**(1/2) * Player.the.base_speed / Player.the.speed, true, true).timeout;
