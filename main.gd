extends Node2D


const SCREEN_W = 1125.0
const SCREEN_H = 648.0


func _ready() -> void:
	spawn()


func _process(_delta: float) -> void:
	if not get_node_or_null("player"):
		$gameover.show()
		if Input.is_action_just_pressed("ui_accept"):
			get_tree().reload_current_scene()
		return

	if $player.position.x < 0 or $player.position.x > SCREEN_W \
			or $player.position.y < 0 or $player.position.y > SCREEN_H:
		$player.queue_free()
	
var points = -10

func spawn():
	if not get_node_or_null("player"):
		return
	$player.SPEED += 10
	points += 10
	$Points.text = str (points)
	var pos = Vector2()
	pos.x = randf_range(0, SCREEN_W)
	pos.y = randf_range(0, SCREEN_H)
	var s = load("res://pickup/pickup.tscn") as PackedScene
	var n = s.instantiate() as Node2D
	n.position = pos
	n.tree_exiting.connect(spawn)
	add_child.call_deferred(n)
	
