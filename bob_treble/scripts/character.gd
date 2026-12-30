extends CharacterBody2D
@onready var area_2d: Area2D = $Area2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var swordcollider: CollisionShape2D = $Area2D/swordcollider
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D

const SPEED = 110.0
const JUMP_VELOCITY = -265.0

var is_attack := false
const attack_dur := 0.2
var attack_timer = 0

var body_collider_x: float
var isdead:= false

const COYOTE_TIME := 0.1
var coyote_timer := 0.0

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

func death():
	if isdead:
		return
	
	isdead = true
	velocity = Vector2.ZERO
	animated_sprite_2d.play("death")
	await $AnimatedSprite2D.animation_finished
	await get_tree().create_timer(0.5).timeout
	get_tree().change_scene_to_file("res://scenes/getup.tscn")
		

func _ready() -> void:
	body_collider_x = collision_shape_2d.position.x

func _physics_process(delta: float) -> void:
	

	if isdead:
		return
	else:
		# Add the gravity.
		if not is_on_floor():
			velocity += get_gravity() * delta

	
		# extra time for Jump
		if is_on_floor():
			coyote_timer = COYOTE_TIME
		else:
			coyote_timer -= delta
		
		# Handle jump.
		if Input.is_action_just_pressed("jump") and coyote_timer >0:
			velocity.y = JUMP_VELOCITY
			coyote_timer = 0
		

		
		# -1, 0, 1
		var direction := Input.get_axis("move_left", "move_right")
		if direction > 0:
			animated_sprite_2d.flip_h = false
			collision_shape_2d.position.x = body_collider_x

		elif direction < 0:
			animated_sprite_2d.flip_h = true
			collision_shape_2d.position.x = -body_collider_x

		collision_shape_2d.scale.x = (-1 if animated_sprite_2d.flip_h else 1)
		
		
		if Input.is_action_just_pressed("attack") and not is_attack:
			attack(direction)
			
		
		if is_attack:
			attack_timer -= delta
			if attack_timer <= 0:
				is_attack = false
		
		if not is_attack:
			sprite_2d.visible = false
			animated_sprite_2d.visible = true
			#swordcollider.visible = false
			
				
			if is_on_floor():
				if direction == 0:
					animated_sprite_2d.play("idle")
				else:
					animated_sprite_2d.play("run")
			else:
				animated_sprite_2d.play("jump")

			# Normal movement
			if direction:
				velocity.x = direction * SPEED
			else:
				velocity.x = move_toward(velocity.x, 0, SPEED)
				
		for i in get_slide_collision_count():
			var collider = get_slide_collision(i).get_collider()
			if collider.name == "bottom_screen":
				death()
				break
		
		move_and_slide()


func attack(direction) -> void:
	is_attack = true
	sprite_2d.visible = true
	animated_sprite_2d.visible = false
	
	attack_timer = attack_dur
	
	sprite_2d.flip_h = animated_sprite_2d.flip_h
	area_2d.scale.x = (-1.0 if animated_sprite_2d.flip_h else 1.0)
	animation_player.play("down_attack")

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body == self:
		return
	if body.is_in_group("notes") and body.has_method("on_hit"):
		body.on_hit()
