extends KinematicBody2D

export var speed := 80
export var use_8_dirs := false          
export var change_min_sec := 2.0        
export var change_max_sec := 4.0          

var _dir := Vector2.ZERO
onready var _timer := Timer.new()

func _ready():
	randomize()
	add_child(_timer)
	_timer.one_shot = true
	_timer.connect("timeout", self, "_pick_new_direction")
	_pick_new_direction()

func _physics_process(delta):
	var vel = _dir * speed
	vel = move_and_slide(vel)

	
	if is_on_wall():
		_pick_new_direction()

func _pick_new_direction():
	_dir = _random_dir()
	
	if _dir == Vector2.ZERO:
		_dir = Vector2.RIGHT
	
	_timer.wait_time = rand_range(change_min_sec, change_max_sec)
	_timer.start()

func _random_dir() -> Vector2:
	if use_8_dirs:
		var dirs8 = [
			Vector2(1,0), Vector2(-1,0), Vector2(0,1), Vector2(0,-1),
			Vector2(1,1).normalized(), Vector2(1,-1).normalized(),
			Vector2(-1,1).normalized(), Vector2(-1,-1).normalized()
		]
		return dirs8[randi() % dirs8.size()]
	else:
		var dirs4 = [Vector2(1,0), Vector2(-1,0), Vector2(0,1), Vector2(0,-1)]
		return dirs4[randi() % dirs4.size()]
