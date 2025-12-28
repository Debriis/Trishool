extends CharacterBody2D

# ==================================================
# SIGNALS
# ==================================================
signal died
var onAutoJumpObject: bool = false

# ==================================================
# PLAYER STATE
# ==================================================
var enemy_inattack_range: bool = false
var enemy_attack_cooldown: bool = true
var health: int = 100
var player_alive: bool = true


# ==================================================
# CONSTANTS
# ==================================================
const SPEED := 150.0
const JUMP_VELOCITY := -250.0


# ==================================================
# NODES
# ==================================================
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var sfx_player: AudioStreamPlayer2D = %sfx_shiva

@export var sfx_jump: AudioStream
@export var sfx_footsteps: AudioStream


# ==================================================
# PHYSICS
# ==================================================
func _physics_process(delta: float) -> void:

	# 🔴 DEAD STATE — FREEZE INPUT, KEEP PHYSICS STABLE
	if not player_alive:
		velocity = Vector2.ZERO
		move_and_slide()
		return

	# 🔹 Gravity
	if not is_on_floor():
		velocity += get_gravity() * delta

	# 🔹 Jump (SHIVA INPUT)
	if Input.is_action_just_pressed("jump_shiva") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		load_sfx(sfx_jump)
		sfx_player.play()

	# 🔹 Movement (SHIVA INPUT)
	var direction := Input.get_axis("move_left_shiva", "move_right_shiva")

	# Flip sprite
	if direction > 0:
		animated_sprite.flip_h = false
	elif direction < 0:
		animated_sprite.flip_h = true

	# Animation + footsteps
	if is_on_floor():
		if direction == 0:
			animated_sprite.play("idle")
			sfx_player.stop()
		else:
			animated_sprite.play("run")
			load_sfx(sfx_footsteps)
			if not sfx_player.playing:
				sfx_player.play()
	else:
		animated_sprite.play("idle")

	# Apply movement
	if direction != 0:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()

	# 🔥 Enemy attack
	if enemy_inattack_range and enemy_attack_cooldown:
		enemy_attack()

	# ☠️ Death check (RUNS ONCE)
	if health <= 0 and player_alive:
		_die()


# ==================================================
# DEATH / RESPAWN
# ==================================================
func _die():
	player_alive = false
	print("Shiva has been killed")
	emit_signal("died")


func respawn(pos: Vector2):
	global_position = pos
	velocity = Vector2.ZERO
	health = 100
	player_alive = true
	enemy_inattack_range = false
	enemy_attack_cooldown = true


# ==================================================
# ENEMY DAMAGE
# ==================================================
func enemy_attack():
	enemy_attack_cooldown = false
	health -= 10
	print("Shiva took damage | health:", health)

	await get_tree().create_timer(1.0).timeout
	enemy_attack_cooldown = true


# ==================================================
# HITBOX SIGNALS
# ==================================================
func _on_player_hittbox_body_entered(body: Node2D) -> void:
	if body.has_method("enemy"):
		enemy_inattack_range = true


func _on_player_hittbox_body_exited(body: Node2D) -> void:
	if body.has_method("enemy"):
		enemy_inattack_range = false


# ==================================================
# SOUND LOADER
# ==================================================
func load_sfx(sfx_to_load):
	if sfx_player.stream != sfx_to_load:
		sfx_player.stop()
		sfx_player.stream = sfx_to_load


# ==================================================
# REQUIRED FOR ENEMY CHECK
# ==================================================
func player():
	pass
