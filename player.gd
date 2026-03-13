extends CharacterBody2D

const SPEED = 100

func _physics_process(delta: float) -> void:
	var direction := Input.get_axis("ui_left", "ui_right")
	rotate(direction*PI*delta)
	velocity = Vector2(100.0, 0).rotated(rotation)

	move_and_slide()
