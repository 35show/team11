extends World
@onready var label: Label = $"CanvasLayer/Label"
@onready var BGM: AudioStreamPlayer = $AudioStreamPlayer

var escosi = 0
var escsel = 0
var notes = 3
var fumen = []
var i = 0
var j = 0
@onready var ITA_SCENE = preload("res://ita.tscn")

var time

# Called when the node enters the scene tree for the first time.
func _ready() :
	label.hide()
	BGM.play()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var ita = ITA_SCENE.instantiate()
	ita.position = Vector2(1000,700)
	add_child(ita)
	if fumen[j] == i:
		j = j + 1
		ita.position = Vector2(1000,700)
		add_child(ita)
	
	if Input.is_action_pressed("q") or Input.is_action_pressed("Esc"):
		if escosi == 0 and escsel == 0:
			label.show()
			BGM.stop()
			escsel = 1
		elif escosi == 0 and escsel == 1:
			label.hide()
			BGM.play()
			escsel = 0
		escosi = 1
		
	if not Input.is_action_pressed("q") and not Input.is_action_pressed("Esc"):
		escosi = 0
		
	i= i + 1
