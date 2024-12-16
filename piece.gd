extends Node2D

signal piece_selected(piece)

@onready var icon_path = $Icon

var slot_ID := -1

var type
var icon
var player

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

func load_icon(peace_name) -> void:
	icon_path.texture = load(DataHandler.PiecesIcons[peace_name]) 
		
func _on_icon_gui_input(event: InputEvent) -> void:
	if event.is_action_pressed("mouse_left"):
		emit_signal("piece_selected", self)
