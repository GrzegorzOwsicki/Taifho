extends Control

@onready var slot_scene = preload("res://slot.tscn")
@onready var BoardGrid = $Board/BoardGrid
@onready var piece_scene = preload("res://piece.tscn")
@onready var Board = $Board
@onready var Bitboard = $Bitboard
@onready var GeneratePath = $GeneratePath

var grid_array := []
var piece_array := []
var icon_offset := Vector2(5,5)

var piece_selected = null

# Called when the node enters the scene tree for the first time.
func _ready():
	
	for i in range(100):
		create_slot()
		
	var colorbit = 0
	for i in range(10):
		for j in range(10):
			if i == 0 and  j == 0:
				grid_array[i*10+j].set_background(Color.DIM_GRAY)
			elif i == 0 and  j == 9:
				grid_array[i*10+j].set_background(Color.DIM_GRAY)
			elif i == 9 and  j == 0:
				grid_array[i*10+j].set_background(Color.DIM_GRAY)
			elif i == 9 and  j == 9:
				grid_array[i*10+j].set_background(Color.DIM_GRAY)
			elif j % 2 == colorbit:
				grid_array[i*10+j].set_background(Color.GRAY)
		if colorbit == 0:
			colorbit = 1
		else :
			colorbit = 0
		
			
	piece_array.resize(100)
	piece_array.fill(0)
	
	call_deferred("set_pieces")
	pass # Replace with function body.

#func print_slot_positions():
#	for i in range(10):
#		for j in range(10):
#			var slot_index = i * 10 + j
#			print( grid_array[slot_index].global_position)
			
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

func create_slot():
	var new_slot = slot_scene.instantiate()
	new_slot.slot_ID = grid_array.size()
	BoardGrid.add_child(new_slot)
	grid_array.push_back(new_slot)
	new_slot.slot_selected.connect(_on_slot_clicked)
	
func _on_slot_clicked(slot) ->void:
	if piece_selected == null:
		return
	if slot.slot_ID in [0,9,90,99]:
		#print("pomin")
		return
	if slot.state == DataHandler.slot_states.NONE:
		return
	move_piece(piece_selected,slot.slot_ID)
	clearBoardFilter()
	var tmp_bitboard = Bitboard.call("GetBitboards",99 - slot.slot_ID)
	set_board_filter(tmp_bitboard[0],tmp_bitboard[1])
	
	
	
func move_piece(piece,destination) -> void:
	if piece_array[destination]:
		piece_array[destination].queue_free()
		piece_array[destination] = 0
		
	var tween = get_tree().create_tween()
	tween.tween_property(piece, "global_position",grid_array[destination].global_position + icon_offset , 0.1)
	piece_array[piece.slot_ID] = 0
	piece_array[destination] = piece
	Bitboard.call("changeBitboard",99 - piece.slot_ID,99 - destination)
	piece.slot_ID = destination
	if(Bitboard.call("gameEndCondition")) != 0:
		gameEnd(Bitboard.call("gameEndCondition"))
		pass
	
	
func add_piece(piece_type,location: int) ->void:
	var new_piece = piece_scene.instantiate()
	Board.add_child(new_piece)
	new_piece.type = piece_type
	new_piece.load_icon(piece_type)
	new_piece.position = grid_array[location].global_position + icon_offset
	piece_array[location] =  new_piece
	new_piece.slot_ID = location
	new_piece.piece_selected.connect(_on_piece_selected)
	
func _on_piece_selected(piece) -> void:
	if not piece_selected:
		piece_selected = piece
		var tmp_bitboard = Bitboard.call("GetBitboards",99 - piece.slot_ID)
		set_board_filter(tmp_bitboard[0],tmp_bitboard[1])
	else:
		if piece_selected == piece:
			piece_selected = null
			clearBoardFilter()
			#print("odzancz")
			
		else:
			#print("pomin")
			return
			
	
		
func set_board_filter(bitmap1:int,bitmap2:int):
	#print(bitmap2)
	for i in range(50):
		if bitmap2 & 1:
			if i != 41 and i != 50:
				grid_array[50 - i].set_filter(DataHandler.slot_states.FREE)
		bitmap2 = bitmap2 >> 1
		
	for i in range(50):
		if bitmap1 & 1:
			if i != 0 and i != 9:
				grid_array[99 - i].set_filter(DataHandler.slot_states.FREE)
		bitmap1 = bitmap1 >> 1

func clearBoardFilter():	
	for i in range(99):
			grid_array[i].set_filter()
	
	#print("set something")
#pieces position on board examle
#1_ySyTyCYr1ySyTyCyB1_/
#rS8_gS/
#rT8_gT/
#rC8_gC/
#rR8_gT/
#rS8_gS/
#rT8_gT/
#rC8_gC/
#rR8_gT/
#1_bSbTbCYb1bSbTbCbR1_
		
func set_pieces():
	var pieces_positions
	#pieces_positions = "01rSrTrCrRrSrTrCrR01/yS08gS/yT08gT/yC08gC/yR08gR/yS08gS/yT08gT/yC08gC/yR08gR/01bSbTbCbRbSbTbCbR01"
	pieces_positions = "01rSrTrCrRrSrTrCrR01/yS08gS/yT08gT/yC08gC/yR08gR/yS02gS05gS/yT08gT/yC08gC/yR08gR/01bSbTbCbRbSbTbCbR01"
	var rows_tab = pieces_positions.split("/")
	var y = 0
	for row in rows_tab:
		var pieces_tab = []
		var i = 0
		while i * 2 < len(row):
			pieces_tab.push_back(row.substr(i*2,2))
			i+=1
		i = 0
		for piece in pieces_tab:
			if piece.is_valid_int():
				i += int(piece)
				pass
			else:
				match piece:
					"yS":
						add_piece("YELLOWSQUARE",y*10+i)
					"rS":
						add_piece("REDSQUARE",y*10+i)
					"bS":
						add_piece("BLUESQUARE",y*10+i)
					"gS":
						add_piece("GREENSQUARE",y*10+i)
					"yC":
						add_piece("YELLOWCIRCLE",y*10+i)
					"rC":
						add_piece("REDCIRCLE",y*10+i)
					"bC":
						add_piece("BLUECIRCLE",y*10+i)
					"gC":
						add_piece("GREENCIRCLE",y*10+i)
					"yT":
						add_piece("YELLOWTRIANGLE",y*10+i)
					"rT":
						add_piece("REDTRIANGLE",y*10+i)
					"bT":
						add_piece("BLUETRIANGLE",y*10+i)
					"gT":
						add_piece("GREENTRIANGLE",y*10+i)
					"yR":
						add_piece("YELLOWRHOMB",y*10+i)
					"rR":
						add_piece("REDRHOMB",y*10+i)
					"bR":
						add_piece("BLUERHOMB",y*10+i)
					"gR":
						add_piece("GREENRHOMB",y*10+i)
				i+=1
		y+=1	
	Bitboard.call("InitBitBoard",pieces_positions)
	
	
func passFunc():
	pass
	
func gameEnd(win):
	if win == 1:
		print("blue win")
	if win == 2:
		print("red win"		)
	if win == 3		:
		print("yellow win"		)
	if win == 4		:
		print("green win"		)
	
