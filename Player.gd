extends KinematicBody2D

export var speed := 75
export var isHidden := false

var velocity := Vector2.ZERO
var _snap_vector := Vector2.DOWN

onready var _interact_area: Area2D = $InteractArea
onready var _sprite: Sprite = $Sprite
onready var _collision_shape: CollisionShape2D = $CollisionShape2D

var in_hide_spot := false
var current_hide_spot: Area2D = null

var in_door_range := false

func _on_interact_area_entered(area: Area2D) -> void:
	if area.is_in_group("HideSpots"):
		in_hide_spot = true
		current_hide_spot = area
		print("entrou dentro da area de esconderijo")
	elif area.is_in_group("Door"):
		in_door_range = true
		print("se aproximou da porta")

func _on_interact_area_exited(area: Area2D) -> void:
	if area == current_hide_spot:
		in_hide_spot = false
		current_hide_spot = null
		print("saiu de dentro da area de esconderijo")
	elif area.is_in_group("Door"):
		in_door_range = false
		print("saiu de perto da porta")


func _input(event):
	if event.is_action_pressed("interact") and in_hide_spot:
		if(!isHidden):
			isHidden = true
			_sprite.visible = false
			velocity.y = 0
			velocity.x = 0
			_collision_shape.set_deferred("disabled", true)
		else:
			isHidden = false
			_sprite.visible = true
			_collision_shape.set_deferred("disabled", false)
	elif event.is_action_pressed("interact") and in_door_range:
		get_tree().change_scene("res://WinScreen.tscn")
		print("Venceu")

func _ready():
	_interact_area.connect("area_entered", self, "_on_interact_area_entered")
	_interact_area.connect("area_exited", self, "_on_interact_area_exited")

func _physics_process(delta:float):
	var input_dir = Vector2.ZERO
	
	input_dir.x = Input.get_action_strength("move_right") - Input.get_action_strength("move_left")
	input_dir.y = Input.get_action_strength("move_down") - Input.get_action_strength("move_up")
	input_dir = input_dir.normalized()
	
	if(!isHidden):
		velocity.x = input_dir.x * speed 
		velocity.y = input_dir.y * speed
	
	var colisao = move_and_collide(velocity*delta)
	velocity = move_and_slide_with_snap(velocity, _snap_vector, Vector2.UP, true)
	
	if colisao:
		var corpo_colidido = colisao.collider
		if corpo_colidido.is_in_group("Inimigo"):
			get_tree().change_scene("res://LoseScreen.tscn")
func _process(delta):
	pass
