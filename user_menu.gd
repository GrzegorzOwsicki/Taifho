extends Control

# Zmienne przechowujące dane
var login_text = ""
var player_created = false
	
var player_blue = null
var player_red = null
var player_yellow = null
var player_green = null
func _ready():
	# Inicjalizacja pierwszego widoku
	setup_login_screen()

# Funkcja inicjalizująca ekran logowania
func setup_login_screen():
	clear_ui()  # Czyszczenie interfejsu
	
	# Pole tekstowe dla loginu
	var login_input = LineEdit.new()
	login_input.name = "LoginInput"
	login_input.placeholder_text = "Podaj login"
	login_input.size = Vector2(200, 30)
	login_input.global_position = Vector2(100, 50)
	add_child(login_input)
	
	# Pole tekstowe dla hasła lub dodatkowej informacji
	var password_input = LineEdit.new()
	password_input.name = "PasswordInput"
	password_input.placeholder_text = "Podaj hasło"
	password_input.size = Vector2(200, 30)
	password_input.global_position = Vector2(100, 100)
	add_child(password_input)
	
	# Przycisk "Zaloguj"
	var login_button = Button.new()
	login_button.name = "LoginButton"
	login_button.text = "Zaloguj"
	login_button.size = Vector2(100, 30)
	login_button.global_position = Vector2(100, 150)
	add_child(login_button)
	login_button.connect("pressed", Callable(self, "_on_login_pressed"))
	
	# Przycisk "Utwórz gracza"
	var create_button = Button.new()
	create_button.name = "CreateButton"
	create_button.text = "Utwórz gracza"
	create_button.size = Vector2(150, 30)
	create_button.global_position = Vector2(250, 150)
	add_child(create_button)
	create_button.connect("pressed", Callable(self, "_on_create_pressed"))

# Funkcja inicjalizująca ekran po zalogowaniu lub utworzeniu gracza
func setup_game_options_screen():
	clear_ui()  # Czyszczenie interfejsu
	
	# Wyświetlanie loginu
	var login_label = Label.new()
	login_label.text = "Zalogowany jako: %s" % login_text
	login_label.global_position = Vector2(100, 50)
	login_label.name = "LoginLabel"
	add_child(login_label)
	
	# Przycisk "Nowa gra"
	var new_game_button = Button.new()
	new_game_button.text = "Nowa gra"
	new_game_button.name = "NewGameButton"
	new_game_button.size = Vector2(150, 30)
	new_game_button.global_position = Vector2(100, 100)
	add_child(new_game_button)
	new_game_button.connect("pressed", Callable(self, "_on_new_game_pressed"))
	
	# Przycisk "Sprawdź gry"
	var check_games_button = Button.new()
	check_games_button.text = "Sprawdź gry"
	check_games_button.name = "CheckGamesButton"
	check_games_button.size = Vector2(150, 30)
	check_games_button.global_position = Vector2(100, 150)
	add_child(check_games_button)
	check_games_button.connect("pressed", Callable(self, "_on_check_games_pressed"))

# Funkcja obsługująca naciśnięcie przycisku "Zaloguj"
func _on_login_pressed():
	
	if !player_blue:
		player_blue = login_text
	elif !player_yellow:
		player_yellow = login_text
	elif !player_red:
		player_red = login_text
	elif !player_green:
		player_green = login_text
	else:
		pass
	var login_input = get_node("LoginInput")
	if login_input:
		login_text = login_input.text
	setup_game_options_screen()

# Funkcja obsługująca naciśnięcie przycisku "Utwórz gracza"
func _on_create_pressed():
	var login_input = get_node("LoginInput")
	if login_input:
		login_text = login_input.text
	player_created = true
	setup_game_options_screen()

# Funkcja obsługująca naciśnięcie przycisku "Nowa gra"
func _on_new_game_pressed():
	# Powrót do ekranu logowania i przygotowanie na nowy proces
	setup_login_screen()

# Funkcja obsługująca naciśnięcie przycisku "Sprawdź gry"
func _on_check_games_pressed():
	clear_ui()  # Czyszczenie interfejsu
	
	# Wyświetlanie listy gier (tymczasowy placeholder)
	var games_label = Label.new()
	games_label.text = "Lista gier:\n- Gra 1\n- Gra 2\n- Gra 3"  # Możesz dodać tutaj dynamiczną listę
	games_label.global_position = Vector2(100, 50)
	games_label.name = "GamesLabel"
	add_child(games_label)
	
	# Przycisk powrotu do opcji
	var back_button = Button.new()
	back_button.text = "Powrót"
	back_button.name = "BackButton"
	back_button.size = Vector2(150, 30)
	back_button.global_position = Vector2(100, 200)
	add_child(back_button)
	back_button.connect("pressed", Callable(self, "setup_game_options_screen"))

# Funkcja czyszcząca interfejs użytkownika
func clear_ui():
	for child in get_children():
		remove_child(child)
		child.queue_free()
