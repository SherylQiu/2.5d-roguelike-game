extends CharacterBody2D

@export var speed: float = 150.0

@onready var anim: AnimationPlayer = $PlayerFoxAnimation

var last_side: String = "right"

func _physics_process(delta: float) -> void:
	var direction := Vector2.ZERO

	if Input.is_action_pressed("move_left"):
		direction.x -= 1
		last_side = "left"

	if Input.is_action_pressed("move_right"):
		direction.x += 1
		last_side = "right"

	if Input.is_action_pressed("move_up"):
		direction.y -= 1

	if Input.is_action_pressed("move_down"):
		direction.y += 1

	direction = direction.normalized()

	velocity = direction * speed
	move_and_slide()

	if direction == Vector2.ZERO:
		anim.stop()
	else:
		if last_side == "left":
			anim.play("walk_left")
		else:
			anim.play("walk_right")
