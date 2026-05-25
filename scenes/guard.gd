extends CharacterBody3D

@onready var player: CharacterBody3D = get_tree().get_first_node_in_group("player")

const SPEED = 5.0
var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")

var dead = false
var is_attacking = false
var attack_range = 10
var guard_health = 100

func _ready():
	add_to_group("enemy")

func _physics_process(delta):

	if dead or is_attacking:
		return

	if player == null:
		return

	var dist_to_player = global_position.distance_to(player.global_position)

	# Stop moving and attack if close enough
	if dist_to_player <= attack_range:
		velocity.x = 0
		velocity.z = 0
		attack()
	else:
		# Move toward player
		var dir = player.global_position - global_position
		dir.y = 0.0
		dir = dir.normalized()

		velocity.x = dir.x * SPEED
		velocity.z = dir.z * SPEED

		$AnimatedSprite3D.play("default")

	# Gravity
	if not is_on_floor():
		velocity.y -= gravity * delta

	look_at(player.global_position)

	move_and_slide()


func attack():

	if is_attacking:
		return

	is_attacking = true

	var dir = player.global_position - global_position
	dir.y = 0.0
	dir = dir.normalized()

	rotation.y = atan2(dir.x, dir.z)

	$AnimatedSprite3D.play("shoot")
	$AudioStreamPlayer2.play()
	if $RayCast3D.is_colliding():
		var collider = $RayCast3D.get_collider()

		if collider.has_method("damage"):
			collider.damage()

	await $AnimatedSprite3D.animation_finished

	is_attacking = false


func die():
	dead = true
	Global.player_score += 5
	$AnimatedSprite3D.play("die")
	$AudioStreamPlayer.play()
	$CollisionShape3D.disabled = true

func take_damage():
	guard_health -= 30
	if guard_health < 0:
		die()
