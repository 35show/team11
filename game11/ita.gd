extends Actor

var x = 1000
var y = 700
var hantei = 0
var kekka = 0
var sposi = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	hantei = hantei + 1
	if Input.is_action_pressed("space"):
		if sposi == 0:
			if hantei < 29 and hantei > 19:
				kekka = 1
		sposi = 1
	
	if not Input.is_action_pressed("space"):
		sposi = 0
		
	if kekka == 0 and Global.tome == 0:
		x = x - 20
		y = (1.0/570.0)*(x-520.0)*(x-520.0)+350.0
		
	elif kekka == 1 and Global.tome == 0:
		x = x + 40
		
	position.x = x
	position.y = y
	

func _on_visible_on_screen_notifier_2d_screen_exited():
	queue_free()
