extends Area3D


# Called when the node enters the scene tree for the first time.

func _on_body_entered(body: Node3D) :
	if body.is_in_group("player") and Global.ammo < 100:
		$AudioStreamPlayer.play()
		Global.ammo += 10
		Global.current_weapon = Global.last_weapon
		print(Global.ammo)
		


func _on_audio_stream_player_finished() :
	queue_free()
