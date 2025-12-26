extends Area2D

@onready var timer: Timer = $Timer


func _on_body_entered(body: Node2D) -> void:
	Engine.time_scale = 0.5#调慢引擎时间
	body.get_node("CollisionShape2D").queue_free()#移除碰撞箱，使玩家掉落
	print("you dead")
	timer.start()


func _on_timer_timeout() -> void:
	Engine.time_scale = 1
	get_tree().reload_current_scene()
