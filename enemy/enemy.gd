extends CharacterBody2D

func _ready():

	while true:
		velocity.x = 0 
		velocity.y = 0 
		match randi_range(0,3):
			0:
				velocity.x = 20 
			1: 
				velocity.x = -20
			2:
				velocity.y = 20
			3:
				velocity.y = -20
		await get_tree().create_timer(0.5).timeout
			

func _physics_process(_delta: float) -> void:
	move_and_slide()
