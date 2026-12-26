extends CharacterBody2D


const WALK_SPEED := 220.0
const RUN_SPEED := 380.0
const JUMP_VELOCITY := -450.0
@onready var attack_hitbox: Area2D = $AttackHitbox
const Attack_Duration: = 0.12
const Attack_CoolDown: = 0.25
var facing : = 1.0
var attack_timer := 0.0
var attack_cooldown_timer := 0.0
var _prev_attack := false


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_key_pressed(KEY_SPACE) and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var dir := 0.0
	if Input.is_key_pressed(KEY_A):
		dir -= 1.0
	if Input.is_key_pressed(KEY_D):
		dir += 1.0
	var speed := RUN_SPEED if Input.is_key_pressed(KEY_SHIFT) else WALK_SPEED
	velocity.x = dir * speed
	
	if dir != 0.0:
		facing = dir
		attack_hitbox.position.x = 40.0 * facing
	if attack_cooldown_timer > 0.0:
		attack_cooldown_timer -= delta
	if attack_timer > 0.0:
		attack_timer -= delta
		if attack_timer <= 0.0:
			attack_hitbox.visible = false
			attack_hitbox.monitoring = false
			
	var attack_held := Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)
	var attack_just_pressed := attack_held and not _prev_attack
	_prev_attack = attack_held
	if attack_just_pressed and attack_cooldown_timer <= 0.0:
		attack_timer = Attack_Duration
		attack_cooldown_timer	= Attack_CoolDown
		attack_hitbox.visible = true
		attack_hitbox.monitoring = true
		
	

	move_and_slide()
