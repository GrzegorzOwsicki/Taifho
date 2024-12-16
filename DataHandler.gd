extends Node


var PiecesIcons

enum slot_states {NONE,FREE}
				
# Called when the node enters the scene tree for the first time.
func _ready():
	PiecesIcons = {
		"REDSQUARE"		 : "res://assets/RedSquare.png",
		"REDCIRCLE" 	 : "res://assets/RedCircle.png",
		"REDRHOMB"  	 : "res://assets/RedRhomb.png",
		"REDTRIANGLE"	 : "res://assets/RedTriangle.png",
		"BLUESQUARE"	 : "res://assets/BlueSquare.png",
		"BLUECIRCLE"	 : "res://assets/BlueCircle.png",
		"BLUERHOMB"      : "res://assets/BlueRhomb.png",
		"BLUETRIANGLE"   : "res://assets/BlueTriangle.png",
		"GREENSQUARE"    : "res://assets/GreenSquare.png",
		"GREENCIRCLE"    : "res://assets/GreenCircle.png",
		"GREENRHOMB"     : "res://assets/GreenRhomb.png",
		"GREENTRIANGLE"  : "res://assets/GreenTriangle.png",
		"YELLOWSQUARE"   : "res://assets/YellowSquare.png",
		"YELLOWCIRCLE"   : "res://assets/YellowCircle.png",
		"YELLOWRHOMB"    : "res://assets/YellowRhomb.png",
		"YELLOWTRIANGLE" : "res://assets/YellowTriangle.png"
	}
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
