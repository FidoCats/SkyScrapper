extends Area2D
class_name Finish



@export var TIMER: Timer
@export var LABEL: Label

var TIME: float



func _ready() -> void:
	body_entered.connect(Touched)
	TIMER.timeout.connect(Timeout)
	TIMER.wait_time = 1
	TIMER.start()



func Touched(_Body):
	var FinalTime = TIME
	print(FinalTime)
	LABEL.text = str(FinalTime)



func Timeout():
	TIME += 1
