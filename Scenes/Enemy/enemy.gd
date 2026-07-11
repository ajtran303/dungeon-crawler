extends CharacterBody2D

@export var stats: EnemyStats
@export var texture: Texture2D
@export var chase_range: float = 150.0

var current_hp: int
var player: Node2D

func _ready() -> void:
	current_hp = stats.max_hp
	player = get_tree().get_first_node_in_group("player")
	$Sprite2D.texture = texture

func _physics_process(delta: float) -> void:
	var distance := global_position.distance_to(player.global_position)
	if distance < chase_range:
		velocity = global_position.direction_to(player.global_position) * stats.move_speed
	else:
		velocity = Vector2.ZERO
	move_and_slide()

func take_damage(amount: int) -> void:
	current_hp -= amount
	if current_hp <= 0:
		queue_free()

func _on_hurtbox_area_entered(area: Area2D) -> void:
	if area.is_in_group("player_hitbox"):
		take_damage(1)


func _on_hitbox_area_entered(area: Area2D) -> void:
	if area.is_in_group("player_hurtbox"):
		player.take_damage(stats.damage, global_position)
