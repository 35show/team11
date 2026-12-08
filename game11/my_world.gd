extends World
@onready var label: Label = $"CanvasLayer/Label"

var escosi = 0
var escsel = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	label.hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_pressed("q") or Input.is_action_pressed("Esc"):
		if escosi == 0 and escsel == 0:
			label.show()
			escsel = 1
		elif escosi == 0 and escsel == 1:
			label.hide()
			escsel = 0
		escosi = 1
		
	if not Input.is_action_pressed("q") and not Input.is_action_pressed("Esc"):
		escosi = 0
