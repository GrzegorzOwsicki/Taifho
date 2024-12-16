using Godot;
using System;
using System.Collections.Generic;
public partial class DataHandlerCs : Node
{
	// Called when the node enters the scene tree for the first time.

	public enum PieceNames {SQUARE,CIRCLE,RHOMB,TRIANGLE}

	public static Dictionary <char, int> FenDict = new Dictionary<char, int>()
	{
		{'S',0},{'C',1},{'R',2},{'T',3}
	};

	public override void _Ready()
	{
	}

	// Called every frame. 'delta' is the elapsed time since the previous frame.
	public override void _Process(double delta)
	{
	}
}
