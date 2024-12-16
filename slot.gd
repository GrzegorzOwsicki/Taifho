extends ColorRect

@onready var Filter_Path = $Filter

var slot_ID := -1
signal slot_selected(slot)
var state = DataHandler.slot_states.NONE


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
	
func set_background(c) -> void:
	color = c

func set_filter(color =  DataHandler.slot_states.NONE):
	state = color

	match color:
		DataHandler.slot_states.NONE:
			Filter_Path.color = Color(0,0,0,0)
		DataHandler.slot_states.FREE:
			Filter_Path.color = Color(0,0,1,0.4)
	
func _on_filter_gui_input(event: InputEvent) -> void:
	if event.is_action_pressed("mouse_left"):
		emit_signal("slot_selected",self)


func _on_gui_input(event: InputEvent) -> void:
	pass # Replace with function body.
