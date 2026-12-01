extends Actor


# Called when the node enters the scene tree for the first time.
func _ready() :
	var i = 0


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) :
	if Input.is_action_pressed("space"):
		$AnimatedSprite2D.animation = "punch"
		# See the note below about the following boolean assignment.
		$AnimatedSprite2D.play()
	if Input.is_action_pressed("q"):
		$AnimatedSprite2D.animation = "punch"
		# See the note below about the following boolean assignment.
		$AnimatedSprite2D.stop()
