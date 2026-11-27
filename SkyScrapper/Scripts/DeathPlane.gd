extends Area2D
class_name DeathPlane



func _ready() -> void:
	body_entered.connect(Kill)



func Kill(Body: Node2D):
	if Body.has_method("Death"):
		Body.Death()
