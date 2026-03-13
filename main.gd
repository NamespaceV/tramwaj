extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawn()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func spawn():
	var pos = Vector2()
	pos.x = randf_range(0, 200)
	pos.y = randf_range(0, 200)
	var s = load("res://pickup/pickup.tscn") as PackedScene
	var n = s.instantiate() as Node2D
	n.position = pos
	n.tree_exiting.connect(spawn)
	add_child.call_deferred(n)
	
