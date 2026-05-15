extends ColorRect

@export var anim: AnimationPlayer

func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_STOP
	mouse_entered.connect(_on_hover)
	mouse_exited.connect(_on_exit)

func _on_hover() -> void:
	if anim:
		anim.play("move_out")

func _on_exit() -> void:
	if anim:
		anim.play("move_back")
