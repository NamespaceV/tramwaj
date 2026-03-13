extends CharacterBody2D

var SPEED = 100.0

func _physics_process(delta: float) -> void:
	var direction := Input.get_axis("ui_left", "ui_right")
	rotate(direction*PI*delta)
	velocity = Vector2(SPEED, 0).rotated(rotation)

	move_and_slide()
	var k = get_last_slide_collision()
	if k:
		queue_free()
