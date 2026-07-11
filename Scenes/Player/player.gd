extends CharacterBody2D


@export var speed: float = 300.0


enum State { IDLE, WALK, ATTACK, HURT }
var current_state: State = State.IDLE

var attacker_position: Vector2

func _physics_process(delta: float) -> void:
	var direction:= Input.get_vector("move_left", "move_right", "move_up", "move_down")
	if current_state not in [State.HURT, State.ATTACK]:
		velocity = direction * speed
	if velocity.x != 0:
		$AnimatedSprite2D.flip_h = velocity.x < 0
	move_and_slide()
	
	if current_state in [State.ATTACK, State.HURT]:
		return
	
	current_state = State.WALK if direction != Vector2.ZERO else State.IDLE
	
	match current_state:
		State.IDLE:
			$AnimatedSprite2D.play("idle")
			$AnimatedSprite2D.modulate = Color.WHITE
		State.WALK:
			$AnimatedSprite2D.play("walk")
			$AnimatedSprite2D.modulate = Color.SKY_BLUE
			
	if Input.is_action_just_pressed("attack"):
		change_state(State.ATTACK)


func take_damage(amount: int, from_position: Vector2) -> void:
	attacker_position = from_position
	change_state(State.HURT)


func change_state(new_state: State) -> void:
	exit_state(current_state)
	current_state = new_state
	enter_state(new_state)
	

func enter_state(state: State) -> void:
	match state:
		State.ATTACK:
			$AnimatedSprite2D.play("attack")
			$AnimatedSprite2D.modulate = Color.YELLOW
			$Hurtbox/CollisionShape2D.disabled = true
			$Hitbox/CollisionShape2D.disabled = false
			velocity = Vector2.ZERO
		State.HURT:
			$AnimatedSprite2D.play("hurt")
			$AnimatedSprite2D.modulate = Color.RED
			velocity = global_position.direction_to(attacker_position) * -400.0



func exit_state(state: State) -> void:
	match state:
		State.ATTACK:
			$Hitbox/CollisionShape2D.disabled = true
			$Hurtbox/CollisionShape2D.disabled = false

func _on_animated_sprite_2d_animation_finished() -> void:
	if current_state in [State.ATTACK, State.HURT]:
		change_state(State.IDLE)
