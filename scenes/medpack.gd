extends Area3D


# Called when the node enters the scene tree for the first time.
func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player") and Global.player_health < 100:
		$AudioStreamPlayer.play()
		Global.player_health = min(Global.player_health + 25, 100)
		set_deferred("monitoring", false)
		



func _on_audio_stream_player_finished():
	queue_free()
