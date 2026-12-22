extends Actor

var i = 0
var sposi = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) :
	i=i-1
	if Input.is_action_pressed("space"):
		if sposi == 0 and Global.tome == 0:
			$AnimatedSprite2D.animation = "punch_L"
			i = 15
			$AnimatedSprite2D.stop()
			$AnimatedSprite2D.play()
			# See the note below about the following boolean assignment.
		
		sposi = 1
		
	if not Input.is_action_pressed("space"):
		if Global.tome == 0:
			sposi = 0
		
		

	if i <= 0:
		# See the note below about the following boolean assignment.
		$AnimatedSprite2D.stop()
		
		$AnimatedSprite2D.animation = "mati"
		$AnimatedSprite2D.play()
