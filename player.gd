extends CharacterBody2D

const dt=0.15;
const SPEED = 300.0
const JUMP_VELOCITY = -400.0
const DASH = 800
var readingSand = false
var sandbuffer = ""
var sanding = false
@export var upgraded = false
var sandcharged=true
@export var printsandcharged=false
@export var printsandbuffer=false

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if !sanding:
		if not is_on_floor():
			velocity += get_gravity() * delta

		# Handle jump.
		if Input.is_action_just_pressed("ui_accept") and is_on_floor():
			velocity.y = JUMP_VELOCITY

		# Get the input direction and handle the movement/deceleration.
		# As good practice, you should replace UI actions with custom gameplay actions.
		var direction := Input.get_axis("ui_left", "ui_right")
		if direction:
			velocity.x = direction * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)

	if readingSand:
		velocity.x=0
		velocity.y=0
	
	if is_on_floor():
		sandcharged=true
		
		
			
#################################################################

	if upgraded and sandcharged:
		if Input.is_action_just_pressed("sandy"):
			readingSand=true
			sanding=true
			$sandtime.start()
			#print("yey")
		if Input.is_action_just_released("sandy"):
			readingSand=false
			#sandcharged=false
			sandevistan(sandbuffer)
		if readingSand:
			sandbuffread()
	
	if !readingSand: #and !sanding:
		#readingSand = false
		if sandbuffer!="":
			if printsandcharged: print(sandbuffer); 
			sandbuffer=""
	#if Input.is_action_just_released("sandy"):
		#sanding=false
	if printsandcharged:
		print(sandcharged)


	move_and_slide()


func sandbuffread():
	
	if Input.is_action_just_pressed("ui_left"):
		sandbuffer+="3"
	if Input.is_action_just_pressed("ui_right"):
		sandbuffer+="1"
	if Input.is_action_just_pressed("ui_up"):
		sandbuffer+="2"	
	if Input.is_action_just_pressed("ui_down"):
		sandbuffer+="4"	
		
func sandevistan(sandbuffer):
	sandcharged=false
	for c in sandbuffer:
		if c=="1":
			velocity.x=DASH
		if c=="2":
			velocity.y=-DASH
		if c=="3":
			velocity.x=-DASH
		if c=="4":
			velocity.y=DASH
		await get_tree().create_timer(dt).timeout
		velocity.x=0
		velocity.y=0
		
	sanding=false	

	#sanding=true
	#for c in sandbuffer:
		#if c=="1":
			#position.x+=DASH*dt
		#if c=="2":
			#position.y+=-DASH*dt
		#if c=="3":
			#position.x+=-DASH*dt
		#if c=="4":
			#position.y+=DASH*dt
		#await get_tree().create_timer(0.2).timeout
	#sanding=false

func _on_sandtime_timeout() -> void:
	#sandcharged=false
	if readingSand:
		readingSand=false
		sandevistan(sandbuffer)
	pass # Replace with function body.


func _on_sandevistan_upgrade_body_entered(body: Node2D) -> void:
	upgraded = true
	pass # Replace with function body.
