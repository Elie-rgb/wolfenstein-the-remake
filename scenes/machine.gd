extends Area3D


# Called when the node enters the scene tree for the first time.
func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		$AudioStreamPlayer.play()
		Global.current_weapon = "machine"
		Global.last_weapon = "machine"
		print(Global.current_weapon)
		


func _on_audio_stream_player_finished() -> void:
	queue_free()
