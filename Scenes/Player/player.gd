extends CharacterBody2D


@export var speed: float = 300.0


func _physics_process(delta: float) -> void:
	var direction:= Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = direction * speed
	if velocity.x != 0:
		$AnimatedSprite2D.flip_h = velocity.x < 0
	move_and_slide()
