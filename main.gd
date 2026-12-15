extends Node3D

var car: CharacterBody3D
var camera: Camera3D
var speed := 0.0
var acceleration := 18.0
var max_speed := 45.0
var turn_speed := 2.0

func _ready():
	create_world()
	create_car()
	create_camera()

func create_world():
	var ground = MeshInstance3D.new()
	var ground_mesh = BoxMesh.new()
	ground_mesh.size = Vector3(300, 1, 300)
	ground.mesh = ground_mesh
	ground.position.y = -0.5
	add_child(ground)

	var road = MeshInstance3D.new()
	var road_mesh = BoxMesh.new()
	road_mesh.size = Vector3(12, 0.1, 300)
	road.mesh = road_mesh
	road.position.y = 0.05
	add_child(road)

func create_car():
	car = CharacterBody3D.new()
	add_child(car)

	var body = MeshInstance3D.new()
	var mesh = BoxMesh.new()
	mesh.size = Vector3(2, 1, 4)
	body.mesh = mesh
	body.position.y = 1
	car.add_child(body)

	var collision = CollisionShape3D.new()
	var shape = BoxShape3D.new()
	shape.size = Vector3(2, 2, 4)
	collision.shape = shape
	collision.position.y = 1
	car.add_child(collision)

func create_camera():
	camera = Camera3D.new()
	add_child(camera)
	camera.current = true
	camera.position = Vector3(0, 5, 9)
	camera.rotation_degrees = Vector3(-20, 0, 0)

func _physics_process(delta):
	if Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_UP):
		speed = move_toward(speed, max_speed, acceleration * delta)
	elif Input.is_key_pressed(KEY_S) or Input.is_key_pressed(KEY_DOWN):
		speed = move_toward(speed, -max_speed / 3, acceleration * delta)
	else:
		speed = move_toward(speed, 0, acceleration * delta)

	if Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT):
		car.rotate_y(turn_speed * delta)
	if Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT):
		car.rotate_y(-turn_speed * delta)

	car.velocity = -car.global_transform.basis.z * speed
	car.move_and_slide()

	camera.global_position = car.global_position + Vector3(0, 5, 9)
	camera.look_at(car.global_position)
