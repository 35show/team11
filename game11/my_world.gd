extends World
@onready var label: Label = $"CanvasLayer/Label"
@onready var BGM: AudioStreamPlayer = $BGM
@onready var SE: AudioStreamPlayer = $SE
@onready var SE2: AudioStreamPlayer = $SE2
@onready var SE3: AudioStreamPlayer = $SE3

var escosi = 0
var escsel = 0
var notes = 3
var bps = 24
var fumen = [32*bps,34*bps,36*bps,38*bps,40*bps,42*bps,44*bps,46*bps,48*bps,50*bps,52*bps,54*bps,56*bps,58*bps,60*bps,61*bps,62*bps,64*bps,66*bps,68*bps,70*bps,72*bps,74*bps,76*bps,78*bps,80*bps,82*bps,84*bps,86*bps,88*bps,90*bps,92*bps,94*bps,96*bps,98*bps,100*bps,102*bps,104*bps,106*bps,108*bps,110*bps,112*bps,114*bps,116*bps,118*bps,120*bps,122*bps,124*bps,126*bps,128*bps,130*bps,132*bps,134*bps,136*bps,138*bps,140*bps,142*bps,144*bps,146*bps,148*bps,150*bps,152*bps,154*bps,156*bps,158*bps,160*bps,162*bps,164*bps,166*bps,168*bps,170*bps,172*bps,174*bps,176*bps,178*bps,180*bps,182*bps,184*bps,186*bps,188*bps,190*bps,192*bps,194*bps,196*bps,198*bps,200*bps,202*bps,203*bps,100000000]
var i = 6
var j = 0
var hantei = 255
var sposi = 0
var miss = 0

@onready var ITA_SCENE = preload("res://ita.tscn")

var time

# Called when the node enters the scene tree for the first time.
func _ready() :
	Global.all = 0
	Global.seikou = 0
	label.hide()
	BGM.play()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	hantei = hantei+1
	if fumen[j] -5 == i:
		SE2.play()
	if i == 60*bps:
		Global.ver = 3
	if fumen[j] == i:
		j = j + 1
		miss = 0
		Global.all = Global.all + 1
		var ita = ITA_SCENE.instantiate()
		ita.position = Vector2(1000,700)
		add_child(ita)
		hantei = 0
		
	if Input.is_action_pressed("space"):
		if sposi == 0:
			if ((hantei <= Global.hantei_min and hantei > Global.hantei_min - 4) or (hantei < Global.hantei_max +4 and hantei >= Global.hantei_max)) and miss == 0:
				miss = 1
				SE2.stop()
				#SE3.play()
			elif hantei < Global.hantei_max and hantei > Global.hantei_min and miss == 0:
				SE2.stop()
				#SE.play()
				print("hantei:",hantei)
		
		sposi = 1
		
	if not Input.is_action_pressed("space"):
		sposi = 0
	
	if Input.is_action_pressed("q") or Input.is_action_pressed("Esc"):
		if escosi == 0 and escsel == 0:
			label.show()
			BGM.stop()
			escsel = 1
			Global.tome = 1
		elif escosi == 0 and escsel == 1:
			label.hide()
			BGM.play()
			escsel = 0
			Global.tome = 0
		escosi = 1
		
	if not Input.is_action_pressed("q") and not Input.is_action_pressed("Esc"):
		escosi = 0
	
	if escsel == 0:
		i= i + 1
		
	if i > 5000:
		_finish()

func _finish() :
	get_tree().change_scene_to_file("res://result.tscn")
