extends Area2D

@onready var timer: Timer = $Timer
@onready var ok: AnimationPlayer = $ok


func _on_body_entered(body):
	Engine.time_scale = 1.0
	Global.man_im_dead.emit()
	var tree = get_tree()
	ok.play("manimdead")
	await get_tree().create_timer(0.6).timeout
	tree.change_scene_to_file("res://scenes/game.tscn")


func _on_timer_timeout() -> void:
	Engine.time_scale = 1.0
	get_tree().reload_current_scene()



func _input(event):
	if event.is_action_pressed("restart"):
		Engine.time_scale = 1.0
		Global.man_im_dead.emit()
		var tree = get_tree()
		ok.play("manimdead")
		await get_tree().create_timer(0.6).timeout
		tree.change_scene_to_file("res://scenes/game.tscn")
