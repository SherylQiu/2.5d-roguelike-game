extends Area2D

@export var speed: float = 500.0
@export var explosion_scene: PackedScene

var target_position: Vector2
var has_target := false


func setup(start_pos: Vector2, target_pos: Vector2) -> void:
	global_position = start_pos
	target_position = target_pos
	has_target = true

	# 让火球朝向目标
	rotation = global_position.angle_to_point(target_position)


func _physics_process(delta: float) -> void:
	if not has_target:
		return

	var direction := global_position.direction_to(target_position)

	global_position += direction * speed * delta

	# 到目标了
	if global_position.distance_to(target_position) < 10.0:
		explode()


func explode() -> void:
	if explosion_scene:
		var explosion = explosion_scene.instantiate()
		get_tree().current_scene.add_child(explosion)

		explosion.global_position = target_position

	queue_free()
