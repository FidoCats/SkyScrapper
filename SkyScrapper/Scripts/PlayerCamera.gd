extends Camera2D
class_name PlayerCamera



@export var PlayerNode: Player
var Resolution: Vector2
var CurrentCell: Vector2



func _ready() -> void:
	Resolution = Vector2(ProjectSettings.get_setting("display/window/size/viewport_width"),ProjectSettings.get_setting("display/window/size/viewport_height"))
	PlayerNode.ScreenNotifier.screen_exited.connect(Reposition)
	PlayerNode.Died.connect(Reposition) 



func _process(_delta: float) -> void:
	GetPosOnGrid(PlayerNode.global_position)
	#global_position = Resolution * CurrentCell
	#print(global_position)



func GetPosOnGrid(Position: Vector2) -> Vector2:
	CurrentCell = Position / Resolution
	#print(CurrentCell)
	return CurrentCell



func Reposition():
	global_position = Resolution * CurrentCell
