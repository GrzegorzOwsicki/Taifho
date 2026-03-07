using Godot;
using System;
using Npgsql;
using System.Data;
using System.Linq;
using System.Linq.Expressions;
using Npgsql.Replication;
using System.Collections.Generic;
using System.Text.Json;


public class PlayerData
    {
        public string PlayerName { get; set; }
        public bool Winner { get; set; }
        public string Color { get; set; }
    }
    public class GameData
    {
        public int GameId { get; set; }
        public string EndPosition { get; set; }
        public string MoveList { get; set; }
        public List<PlayerData> Players { get; set; }
    }
public partial class DbHandler : Node
{   
    
	// Called when the node enters the scene tree for the first time.
    NpgsqlConnection connection;
	public override void _Ready()
	{
		ConnectToDatabase();
	}

	// Called every frame. 'delta' is the elapsed time since the previous frame.
	public override void _Process(double delta)
	{
	}

    private string connectionString = "Host=localhost;port=5432;Username=postgres;Password=admin;Database=TAIFODB";

    private void ConnectToDatabase()
    {
        try
        {
            connection = new NpgsqlConnection(connectionString);
            
            connection.Open();

            GD.Print("Connected to PostgreSQL!");
        }
        catch (Exception ex)
        {
            GD.PrintErr($"Failed to connect to PostgreSQL: {ex.Message}");
        }
    }

	public void InsertUser(string name){
		using (var cmd = new NpgsqlCommand("CALL addPlayer(@name);", connection))
                {
                    cmd.Parameters.AddWithValue("name", name);
                    cmd.ExecuteNonQuery();
                }
	}
	public void InsertGame(string Winner,string moves, string endposition,string red,string blue,string yellow,string green){
		InsertUser(blue);
        InsertUser(yellow);
        InsertUser(red);
        InsertUser(green);
        using (var cmd = new NpgsqlCommand("CALL public.addgame(@g_movelist,@g_endposition)", connection))
                {
                    cmd.Parameters.AddWithValue("g_movelist", moves);
                    cmd.Parameters.AddWithValue("g_endposition", endposition);
                    cmd.ExecuteNonQuery();
                }

        using (var cmd = new NpgsqlCommand("CALL public.addplayergame(@pg_winner,@pg_color,@pg_movelist,@pg_player)", connection))
                {
                    if (Winner == blue){
                        cmd.Parameters.AddWithValue("pg_winner", true);
                    }
                    else{
                        cmd.Parameters.AddWithValue("pg_winner", false);
                    }
                    cmd.Parameters.AddWithValue("pg_color", "blue");
                    cmd.Parameters.AddWithValue("pg_movelist", moves);
                    cmd.Parameters.AddWithValue("pg_player", blue);
                    cmd.ExecuteNonQuery();
                }
        using (var cmd = new NpgsqlCommand("CALL public.addplayergame(@pg_winner,@pg_color,@pg_movelist,@pg_player)", connection))
                {
                    if (Winner == yellow){
                        cmd.Parameters.AddWithValue("pg_winner", true);
                    }
                    else{
                        cmd.Parameters.AddWithValue("pg_winner", false);
                    }
                    cmd.Parameters.AddWithValue("pg_color", "yellow");
                    cmd.Parameters.AddWithValue("pg_movelist", moves);
                    cmd.Parameters.AddWithValue("pg_player", yellow);
                    cmd.ExecuteNonQuery();
                }
        using (var cmd = new NpgsqlCommand("CALL public.addplayergame(@pg_winner,@pg_color,@pg_movelist,@pg_player)", connection))
                {
                    if (Winner == red){
                        cmd.Parameters.AddWithValue("pg_winner", true);
                    }
                    else{
                        cmd.Parameters.AddWithValue("pg_winner", false);
                    }
                    cmd.Parameters.AddWithValue("pg_color", "red");
                    cmd.Parameters.AddWithValue("pg_movelist", moves);
                    cmd.Parameters.AddWithValue("pg_player", red);
                    cmd.ExecuteNonQuery();
                }
        using (var cmd = new NpgsqlCommand("CALL public.addplayergame(@pg_winner,@pg_color,@pg_movelist,@pg_player)", connection))
                {
                    if (Winner == green){
                        cmd.Parameters.AddWithValue("pg_winner", true);
                    }
                    else{
                        cmd.Parameters.AddWithValue("pg_winner", false);
                    }
                    cmd.Parameters.AddWithValue("pg_color", "green");
                    cmd.Parameters.AddWithValue("pg_movelist", moves);
                    cmd.Parameters.AddWithValue("pg_player", green);
                    cmd.ExecuteNonQuery();
                }
	}

	public String getGameData(){
        var games = new Dictionary<int, GameData>();

        using (var command = new NpgsqlCommand("SELECT * FROM getgamedata()", connection))
        {
            using (var reader = command.ExecuteReader())
            {
                while (reader.Read())
                {
                    int gameId = reader.GetInt32(reader.GetOrdinal("game_id"));
                    string endPosition = reader.GetString(reader.GetOrdinal("endposition"));
                    string moveList = reader.GetString(reader.GetOrdinal("movelist"));
                    string playerName = reader.GetString(reader.GetOrdinal("player_name"));
                    bool winner = reader.GetBoolean(reader.GetOrdinal("winner"));
                    string color = reader.GetString(reader.GetOrdinal("color"));

                    if (!games.ContainsKey(gameId))
                    {
                        games[gameId] = new GameData
                        {
                            GameId = gameId,
                            EndPosition = endPosition,
                            MoveList = moveList,
                            Players = new List<PlayerData>()
                        };
                    }

                    games[gameId].Players.Add(new PlayerData
                    {
                        PlayerName = playerName,
                        Winner = winner,
                        Color = color
                    });
                }
            }
        }
        String json =  JsonSerializer.Serialize(games, new JsonSerializerOptions { WriteIndented = true });
        return json;
    }
        
}      

