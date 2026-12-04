extends Area2D
class_name Spike

signal A(Text: String)



func _ready() -> void:
	body_entered.connect(Touched)
	
	A.connect(PrintMessage)
	A.emit("Ahoj")



func Touched(Body: Node2D):
	if Body.has_method("Death"):
		Body.Death()



func PrintMessage(Text: String):
	print(Text)
