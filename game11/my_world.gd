extends World
@onready var label: Label = $"CanvasLayer/Label"
@onready var BGM: AudioStreamPlayer = $BGM
@onready var SE: AudioStreamPlayer = $SE
@onready var SE2: AudioStreamPlayer = $SE2

var escosi = 0
var escsel = 0
var notes = 3
var bps = 24
var fumen = [2*bps,4*bps,6*bps,8*bps,10*bps,12*bps,14*bps,16*bps,18*bps,20*bps,22*bps,24*bps,26*bps,28*bps,30*bps,32*bps,34*bps,36*bps,38*bps,40*bps,42*bps,44*bps,46*bps,48*bps,50*bps,52*bps,54*bps,56*bps,58*bps,60*bps,62*bps,64*bps,66*bps,68*bps,70*bps,72*bps,5400]
var i = 6
var j = 0
var hantei = 255
var sposi = 0

@onready var ITA_SCENE = preload("res://ita.tscn")

var time

# Called when the node enters the scene tree for the first time.
func _ready() :
	label.hide()
	BGM.play()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	hantei = hantei+1
	if fumen[j] -5 == i:
		SE2.play()
		pass
	
	if fumen[j] == i:
		j = j + 1
		var ita = ITA_SCENE.instantiate()
		ita.position = Vector2(1000,700)
		add_child(ita)
		hantei = 0
		
	if Input.is_action_pressed("space"):
		if sposi == 0:
			if hantei < 29 and hantei > 19:
				SE2.stop()
				SE.play()
				print("hantei:",hantei)
		
		sposi = 1
		
	if not Input.is_action_pressed("space"):
		sposi = 0
	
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
