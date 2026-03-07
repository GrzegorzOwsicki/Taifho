extends Control

@onready var slot_scene = preload("res://slot.tscn")
@onready var BoardGrid = $Board/BoardGrid
@onready var piece_scene = preload("res://piece.tscn")
@onready var Board = $Board
@onready var Bitboard = $Bitboard
@onready var GeneratePath = $GeneratePath
@onready var DBHandler = $DBHandler

var grid_array := []
var piece_array := []
var icon_offset := Vector2(5,5)

var piece_selected = null
var move_string = ""

var game_active = false

var turn = 0
var blue_name
var yellow_name
var red_name
var green_name

func _on_startGame_pressed():
	if get_node("input_blue").text.strip_edges() == "":
		return
	if get_node("input_yellow").text.strip_edges() == "" || get_node("input_yellow").text.strip_edges() == get_node("input_blue").text.strip_edges():
		return
	if get_node("input_red").text.strip_edges() == "" || get_node("input_red").text.strip_edges() == get_node("input_blue").text.strip_edges() || get_node("input_red").text.strip_edges() == get_node("input_yellow").text.strip_edges():
		return
	if get_node("input_green").text.strip_edges() == "" ||get_node("input_green").text.strip_edges() == get_node("input_blue").text.strip_edges() || get_node("input_green").text.strip_edges() == get_node("input_yellow").text.strip_edges() || get_node("input_green").text.strip_edges() == get_node("input_red").text.strip_edges():
		return
	blue_name = get_node("input_blue").text.strip_edges()
	yellow_name = get_node("input_yellow").text.strip_edges()
	red_name = get_node("input_red").text.strip_edges()
	green_name = get_node("input_green").text.strip_edges()
	
	get_node("button_start_game").queue_free()
	get_node("input_yellow").queue_free()
	get_node("input_red").queue_free()
	get_node("input_green").queue_free()
	get_node("input_blue").queue_free()
	start_game()

func loginpage():
	get_node("button_new_game").queue_free()
	get_node("button_check_games").queue_free()
	
	var input_blue = LineEdit.new()
	input_blue.name = "input_blue"
	input_blue.global_position = Vector2(710, 50)
	input_blue.size = Vector2(360,50)
	add_child(input_blue)
	
	var input_yellow = LineEdit.new()
	input_yellow.name = "input_yellow"
	input_yellow.global_position = Vector2(710, 110)
	input_yellow.size = Vector2(360,50)
	add_child(input_yellow)
	
	var input_red = LineEdit.new()
	input_red.name = "input_red"
	input_red.global_position = Vector2(710, 170)
	input_red.size = Vector2(360,50)
	add_child(input_red)
	
	var input_green = LineEdit.new()
	input_green.name = "input_green"
	input_green.global_position = Vector2(710, 230)
	input_green.size = Vector2(360,50)
	add_child(input_green)
	
	var button_start_game = Button.new()
	button_start_game.text = "Uruchom grę"
	button_start_game.name = "button_start_game"
	button_start_game.global_position = Vector2(835, 290)
	button_start_game.size = Vector2(80,50)
	add_child(button_start_game)
	button_start_game.connect("pressed", Callable(self,"_on_startGame_pressed"))

func _on_newGame_pressed():
	loginpage()
	
func _on_checkGames_pressed():
	var jsondata = DBHandler.call("getGameData")
	jsondata = JSON.parse_string(jsondata)
	for game_id in jsondata:
		var game = jsondata[game_id]
		var red = ""
		var blue = ""
		var yellow = ""
		var green = ""
		var movelist = game["MoveList"]
		var pos = game["EndPosition"]
		var winner = ""
		for j in game["Players"]:
			if j["Winner"]:
				winner = j["PlayerName"]
			match j["Color"]:
				"red":
					red =  j["PlayerName"]
				"blue":
					blue =  j["PlayerName"]
				"yellow":
					yellow =  j["PlayerName"]
				"green":
					green =  j["PlayerName"]
		print("ID:%s, zwycięzca:%s, czerwony:%s, niebieski %s, żółty:%s, zielony:%s, ruchy:%s, pozycja końcowa:%s"%[game_id,winner,red,blue,yellow,green,movelist,pos])
		

func menu():
	var button_new_game = Button.new()
	button_new_game.text = "Utworz grę"
	button_new_game.name = "button_new_game"
	button_new_game.global_position = Vector2(700, 50)
	button_new_game.size = Vector2(170,100)
	add_child(button_new_game)
	button_new_game.connect("pressed", Callable(self,"_on_newGame_pressed"))
	
	var button_check_games = Button.new()
	button_check_games.text = "Sprawdz gry"
	button_check_games.name = "button_check_games"
	button_check_games.global_position = Vector2(920, 50)
	button_check_games.size = Vector2(170,100)
	add_child(button_check_games)
	button_check_games.connect("pressed", Callable(self,"_on_checkGames_pressed"))
# Called when the node enters the scene tree for the first time.

func _ready():
	menu()
	create_board()
	pass # Replace with function body.

#func print_slot_positions():
#	for i in range(10):
#		for j in range(10):
#			var slot_index = i * 10 + j
#			print( grid_array[slot_index].global_position)
			
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

func create_board():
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
	
func start_game():
	piece_array.resize(100)
	piece_array.fill(0)
	game_active = true
	call_deferred("set_pieces")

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
	turn+=1
	piece_selected = null
	clearBoardFilter()
	
	
func move_piece(piece,destination) -> void:

		
	var tween = get_tree().create_tween()
	tween.tween_property(piece, "global_position",grid_array[destination].global_position + icon_offset , 0.1)
	piece_array[piece.slot_ID] = 0
	piece_array[destination] = piece
	Bitboard.call("changeBitboard",99 - piece.slot_ID,99 - destination)
	move_string += "%s-%s|"%[piece.slot_ID,destination]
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
	match piece_type:
					"YELLOWSQUARE":
						new_piece.player = 1
					"REDSQUARE":
						new_piece.player = 2
					"BLUESQUARE":
						new_piece.player = 0
					"GREENSQUARE":
						new_piece.player = 3
					"YELLOWCIRCLE":
						new_piece.player = 1
					"REDCIRCLE":
						new_piece.player = 2
					"BLUECIRCLE":
						new_piece.player = 0
					"GREENCIRCLE":
						new_piece.player = 3
					"YELLOWTRIANGLE":
						new_piece.player = 1
					"REDTRIANGLE":
						new_piece.player = 2
					"BLUETRIANGLE":
						new_piece.player = 0
					"GREENTRIANGLE":
						new_piece.player = 3
					"YELLOWRHOMB":
						new_piece.player = 1
					"REDRHOMB":
						new_piece.player = 2
					"BLUERHOMB":
						new_piece.player = 0
					"GREENRHOMB":
						new_piece.player = 3
	piece_array[location] =  new_piece
	new_piece.slot_ID = location
	new_piece.piece_selected.connect(_on_piece_selected)
	
func _on_piece_selected(piece) -> void:

	if !game_active:
		return
	if piece.player != turn % 4:
		return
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
	pieces_positions = "01rSrT01rRrSrTrCrR01/yS08gS/yT08gT/yC04rC03gC/yR08gR/yS08gS/yT04bC03gT/yC08gC/yR08gR/01bSbT01bRbSbTbCbR01/"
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
	
func save_pos():
	var pos = ""
	var n = 0
	for i in range(len(piece_array)):
		if piece_array[i]:
			if n:
				match piece_array[i].type:
					"YELLOWSQUARE":
						pos += "%d%d%s" % [0,n,"yS"] 
					"REDSQUARE":
						pos += "%d%d%s" % [0,n,"rS"]  
					"BLUESQUARE":
						pos += "%d%d%s" % [0,n,"bS"] 
					"GREENSQUARE":
						pos += "%d%d%s" % [0,n,"gS"]  
					"YELLOWCIRCLE":
						pos += "%d%d%s" % [0,n,"yC"]  
					"REDCIRCLE":
						pos += "%d%d%s" % [0,n,"rC"] 
					"BLUECIRCLE":
						pos += "%d%d%s" % [0,n,"bC"] 
					"GREENCIRCLE":
						pos += "%d%d%s" % [0,n,"gC"] 
					"YELLOWTRIANGLE":
						pos += "%d%d%s" % [0,n,"yT"] 
					"REDTRIANGLE":
						pos += "%d%d%s" % [0,n,"rT"] 
					"BLUETRIANGLE":
						pos += "%d%d%s" % [0,n,"bT"] 
					"GREENTRIANGLE":
						pos += "%d%d%s" % [0,n,"gT"]
					"YELLOWRHOMB":
						pos += "%d%d%s" % [0,n,"yR"] 
					"REDRHOMB":
						pos += "%d%d%s" % [0,n,"rR"]
					"BLUERHOMB":
						pos += "%d%d%s" % [0,n,"bR"]
					"GREENRHOMB":
						pos += "%d%d%s" % [0,n,"gR"]
			else:
				match piece_array[i].type:
					"YELLOWSQUARE":
						pos += "%s" % ["yS"] 
					"REDSQUARE":
						pos += "%s" % ["rS"]  
					"BLUESQUARE":
						pos += "%s" % ["bS"] 
					"GREENSQUARE":
						pos += "%s" % ["gS"]  
					"YELLOWCIRCLE":
						pos += "%s" % ["yC"]  
					"REDCIRCLE":
						pos += "%s" % ["rC"] 
					"BLUECIRCLE":
						pos += "%s" % ["bC"] 
					"GREENCIRCLE":
						pos += "%s" % ["gC"] 
					"YELLOWTRIANGLE":
						pos += "%s" % ["yT"] 
					"REDTRIANGLE":
						pos += "%s" % ["rT"] 
					"BLUETRIANGLE":
						pos += "%s" % ["bT"] 
					"GREENTRIANGLE":
						pos += "%s" % ["gT"]
					"YELLOWRHOMB":
						pos += "%s" % ["yR"] 
					"REDRHOMB":
						pos += "%s" % ["rR"]
					"BLUERHOMB":
						pos += "%s" % ["bR"]
					"GREENRHOMB":
						pos += "%s" % ["gR"]
			n = 0
			if i % 10 == 9:
				pos += "/"
			continue
		n += 1
		if i % 10 == 9 && n == 10:
			pos += "%2d/" % 10
			n = 0
			continue
		if i == 99 && n:
			pos += "%d%d"%[0,n]
	
	return pos

func clear_borad():
	for i in piece_array:
		if i:
			i.queue_free()
			i = 0
	
	clearBoardFilter()
	move_string = ""
	turn = 0
	piece_selected = null

	pass
	
func _on_button_restart_game():
	clear_borad()
	menu()
	get_node("button_restart_game").queue_free()
	pass
	
func gameEnd(win):
	var winner
	if win == 1:
		winner = blue_name
		print("blue win")
	if win == 2:
		winner = red_name
		print("red win")
	if win == 3:
		winner = yellow_name
		print("yellow win")
	if win == 4:
		winner = green_name
		print("green win")
	game_active = false
	move_string = move_string.left(move_string.length() - 1)
	var end_pos = save_pos()
	DBHandler.call("InsertGame",winner,move_string,end_pos,red_name,blue_name,yellow_name,green_name)
	
	var button_restart_game = Button.new()
	button_restart_game.text = "Zrestartuj grę"
	button_restart_game.name = "button_restart_game"
	button_restart_game.global_position = Vector2(835, 290)
	button_restart_game.size = Vector2(80,50)
	add_child(button_restart_game)
	button_restart_game.connect("pressed", Callable(self,"_on_button_restart_game"))
	

	
