extends Node2D



@export var PlayButton: Button
@export var QuitButton: Button
@export var Background: Sprite2D
@export var Camera: Camera2D
@export var LevelList: ItemList

var Levels: PackedStringArray = []
var DirPath: String = "res://Scenes/Levels/"
var LevelDirectory: DirAccess = DirAccess.open(DirPath)

var LevelListShown: bool = false
var LLStartPos: Vector2





func _ready() -> void:
	PlayButton.pressed.connect(ShowLevels)
	QuitButton.pressed.connect(Quit)
	LevelList.item_selected.connect(LevelSelected)
	
	LevelList.visible = LevelListShown
	
	#for i in LevelDirectory.get_files_at():
	Levels = LevelDirectory.get_files()
	for i in Levels:
		#var iLevel = str(Levels)
		LevelList.add_item(str(i))
	
	LLStartPos = LevelList.position



func _unhandled_input(_event: InputEvent) -> void:
	if _event is InputEventMouseMotion:
		Camera.position = lerp(Camera.position, Vector2(960,544) + _event.relative, 0.25)
		Camera.position = clamp(Camera.position, Vector2(0,0) - (Vector2(960,544) * 2), Vector2(1490,816))
		print(Camera.position)



func _process(_delta: float) -> void:
	if not LevelListShown:
		LevelList.position.x = lerpf(LevelList.position.x, LLStartPos.x, 0.15)
		if LevelList.position.x < LLStartPos.x + 0.1:
			LevelList.visible = false
		
	else:
		LevelList.position.x = lerpf(LevelList.position.x, LLStartPos.x + 456, 0.15)
	if LevelList.position.x >= LLStartPos.x + 0.1: # 456
		LevelList.visible = true



func ShowLevels():
	LevelListShown = !LevelListShown
	print(LevelListShown)



func Quit():
	OS.kill(OS.get_process_id())



func LevelSelected(Index: int):
	var SelectedLevel = Levels[Index]
	var Path: String = str(DirPath, SelectedLevel)
	print(Path)
	get_tree().change_scene_to_file(Path)
