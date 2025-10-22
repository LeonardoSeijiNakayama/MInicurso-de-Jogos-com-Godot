extends PanelContainer

onready var btnExit: Button = $CenterContainer/VBoxContainer/ExitBtn
onready var btnPlay: Button = $CenterContainer/VBoxContainer/PlayBtn

# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if btnExit.pressed:
		get_tree().quit()
	
	if btnPlay.pressed:
		get_tree().change_scene("res://Main.tscn")
	pass
