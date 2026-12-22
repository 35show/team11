extends Actor
@onready var SE: AudioStreamPlayer = $SE
@onready var SE2: AudioStreamPlayer = $SE2

var x = 1000
var y = 700
var hantei = 0
var kekka = 0
var sposi = 0
var nnn = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	hantei = hantei + 1
	if Input.is_action_pressed("space"):
		if sposi == 0:
			if hantei < Global.hantei_max and hantei > Global.hantei_min and kekka == 0:
				kekka = 1
				Global.seikou = Global.seikou + 1
				Global.ver = Global.ver - 1
				SE.play()
			elif ( (hantei <= Global.hantei_min and hantei > Global.hantei_min - 4) or (hantei < Global.hantei_max + 4 and hantei >= Global.hantei_max) ) and kekka == 0:
				kekka = 2
				Global.ver = Global.ver - 1
				SE2.play()
			elif hantei >= Global.hantei_max+4 and nnn == 0:
				Global.ver = Global.ver - 1
				nnn = 1
		sposi = 1
	
	if not Input.is_action_pressed("space"):
		sposi = 0
		
	if kekka == 0 and Global.tome == 0:
		x = x - 20
		y = (1.0/570.0)*(x-520.0)*(x-520.0)+350.0
		
	elif kekka == 1 and Global.tome == 0:
		x = x + 40
	
	elif kekka == 2 and Global.tome == 0:
		x = x + 20
		y = (1.0/570.0)*(x-520.0)*(x-520.0)+350.0
		
	position.x = x
	position.y = y
	

func _on_visible_on_screen_notifier_2d_screen_exited():
	queue_free()
