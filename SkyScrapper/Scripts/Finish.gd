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
	if _Body.is_in_group("Player"):
		var FinalTime = TIME
		print(FinalTime)
		LABEL.text = str(FinalTime)
		await get_tree().create_timer(1.5).timeout
		get_tree().change_scene_to_file("res://Scenes/MainMenu.tscn")



func Timeout():
	TIME += 1
