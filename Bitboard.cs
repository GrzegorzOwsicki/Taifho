using Godot;
using System;
using System.Data;
using System.Linq;
using System.Linq.Expressions;
using System.Numerics;


public partial class Bitboard : Godot.Node
{
	// Called when the node enters the scene tree for the first time.


	public BigInteger[] RedPieces = {0,0,0,0};
	public BigInteger[] BluePieces = {0,0,0,0};
	public BigInteger[] YellowPieces = {0,0,0,0};
	public BigInteger[] GreenPieces = {0,0,0,0};

	public override void _Ready()
	{
	} 

	// Called every frame. 'delta' is the elapsed time since the previous frame.
	public override void _Process(double delta)
	{
	}

	public void ClearBitboard(){
		Array.Clear(RedPieces);
		Array.Clear(BluePieces);
		Array.Clear(YellowPieces);
		Array.Clear(GreenPieces);
	}
	public void InitBitBoard(string fen){
		ClearBitboard();
		string[] rows_tab = fen.Split('/');
		foreach (string row in rows_tab){
			string[] pieces_tab = new string[row.Length / 2];
			int i = 0;
			while (i*2 < row.Length){
				pieces_tab[i] = row.Substr(i*2,2);
				i += 1;
			}
			foreach (string piece in pieces_tab){
				if (int.TryParse(piece, out int value)){
					LeftShift(int.Parse(piece));
				}
				else{
					LeftShift(1);
					switch(piece[0]){
						case 'r':
							RedPieces[DataHandlerCs.FenDict[piece[1]]] |= BigInteger.One;
							break;
						case 'b':
							BluePieces[DataHandlerCs.FenDict[piece[1]]] |= BigInteger.One;
							break;
						case 'y':
							YellowPieces[DataHandlerCs.FenDict[piece[1]]] |= BigInteger.One;
							break;
						case 'g':
							GreenPieces[DataHandlerCs.FenDict[piece[1]]] |= BigInteger.One;
							break;
						}
					
						
					}
				
				
			}
		}

	}

	public void LeftShift(int ShiftAmount){
		for (int piece = 0; piece < RedPieces.Length; piece++){
			RedPieces[piece] <<= ShiftAmount;
		}
		for (int piece = 0; piece < BluePieces.Length; piece++){
			BluePieces[piece] <<= ShiftAmount;
		}
		for (int piece = 0; piece < YellowPieces.Length; piece++){
			YellowPieces[piece] <<= ShiftAmount;
		}
		for (int piece = 0; piece < GreenPieces.Length; piece++){
			GreenPieces[piece] <<= ShiftAmount;
		}
	}

	public BigInteger getRedBitboard(){
		BigInteger ans = 0;
		foreach(BigInteger piece in RedPieces){
			ans|= ans+piece;
		}
		return ans;
	}
	public BigInteger getBlueBitboard(){
		BigInteger ans = 0;
		foreach(BigInteger piece in BluePieces){
			ans |= ans+piece;
		}
		return ans;
	}
	public BigInteger getGreenBitboard(){
		BigInteger ans = 0;
		foreach(BigInteger piece in GreenPieces){
			ans |= ans+piece;
		}
		return ans;
	}
	public BigInteger getYellowBitboard(){
		BigInteger ans = 0;
		foreach(BigInteger piece in YellowPieces){
			ans |= ans+piece;
		}
		return ans;
	}



	public BigInteger getFullBoard(){
		BigInteger ans = 0;
		ans |= getRedBitboard() + getBlueBitboard() + getGreenBitboard() + getYellowBitboard();
		return ans;
	}


	public Int64[] GetBitboards(int position){
		Int64 [] bitmaps = new Int64[2];
		// for  bimaps larger than 50 bits need two bitmaps
		if((BigInteger.One << position & getRedBitboard()) == 1){
			foreach (int i in RedPieces){
				if((BigInteger.One << position & RedPieces[i])  == 1){
					// for tringle i guess
					break;
				}
			}
		}
		GeneratePath test = new GeneratePath();
		string piece = checkFigure(position);

		BigInteger debug = 0;
		switch (piece){
			case "redSquare":
				debug = test.Squarepath(position,getFullBoard(), "red");
				break;
			case "redRhomb":
				debug = test.rhombPath(position,getFullBoard(),"red");
				break;
			case "redCircle":
				debug = test.circlePath(position,getFullBoard(),"red");
				break;
			case "redTriangle":
				debug = test.RedTrianglePath(position,getFullBoard());
				break;
			case "blueSquare":
				debug = test.Squarepath(position,getFullBoard(),"blue");
				break;
			case "blueRhomb":
				debug = test.rhombPath(position,getFullBoard(),"blue");
				break;
			case "blueCircle":
				debug = test.circlePath(position,getFullBoard(),"blue");
				break;
			case "blueTriangle":
				debug = test.BlueTrianglePath(position,getFullBoard());
				break;
			case "greenSquare":
				debug = test.Squarepath(position,getFullBoard(),"green");
				break;
			case "greenRhomb":
				debug = test.rhombPath(position,getFullBoard(),"green");
				break;
			case "greenCircle":
				debug = test.circlePath(position,getFullBoard(),"green");
				break;
			case "greenTriangle":
				debug = test.GreenTrianglePath(position,getFullBoard());
				break;
			case "yellowSquare":
				debug = test.Squarepath(position,getFullBoard(),"yellow");
				break;
			case "yellowRhomb":
				debug = test.rhombPath(position,getFullBoard(),"yellow");
				break;
			case "yellowCircle":
				debug = test.circlePath(position,getFullBoard(),"yellow");
				break;
			case "yellowTriangle":
				debug = test.YellowTrianglePath(position,getFullBoard());
				break;

		}
	
		if (debug.GetBitLength() > 50){
			string bitmapStr = BigintToBin(debug);
			string bitmapOne = bitmapStr.Substr(bitmapStr.Length - 50,50);
			string bitmapTwo = bitmapStr.Substr(0,bitmapStr.Length - 49);
			bitmaps[0] = Convert.ToInt64(bitmapOne,2);
			bitmaps[1] = Convert.ToInt64(bitmapTwo,2);
			return bitmaps;

		}
		bitmaps[1] = 0;
		bitmaps[0] = Convert.ToInt64(BigintToBin(debug), 2);
		return bitmaps;
	}
	
	public string BigintToBin(BigInteger Bigint){
		string binary = "";
		while(Bigint >=1){
			if(Bigint % 2 == 1){
				binary =  "1" + binary;
			}
			else{
				binary = "0" + binary;
			}
			Bigint = (Bigint/2);

		}
		if (binary == ""){
			binary = "0";
		}
		return binary;
	}

	public string checkFigure(int position){
		if((BigInteger.One << position & getRedBitboard()) != 0){
			for(int i = 0 ; i < 4; i++){
				if((BigInteger.One << position & RedPieces[i]) != 0){
					switch(i){
						case 0:
							return "redSquare";
						case 1:
							return "redCircle";
						case 2:
							return "redRhomb";					
						case 3:
							return "redTriangle";		
					}
				}
			}
		}
		else if((BigInteger.One << position & getBlueBitboard()) != 0){
			for(int i = 0 ; i < 4; i++){
				if((BigInteger.One << position & BluePieces[i]) != 0){
					switch(i){
						case 0:
							return "blueSquare";
						case 1:
							return "blueCircle";
						case 2:
							return "blueRhomb";					
						case 3:
							return "blueTriangle";		
					}
				}
			}
		}
		else if((BigInteger.One << position & getYellowBitboard()) != 0){
			for(int i = 0 ; i < 4; i++){
				if((BigInteger.One << position & YellowPieces[i]) != 0){
					switch(i){
						case 0:
							return "yellowSquare";
						case 1:
							return "yellowCircle";
						case 2:
							return "yellowRhomb";					
						case 3:
							return "yellowTriangle";		
					}
				}
			}
		}
		else if((BigInteger.One << position & getGreenBitboard()) != 0){
			for(int i = 0 ; i < 4; i++){
				if((BigInteger.One << position & GreenPieces[i]) != 0){
					switch(i){
						case 0:
							return "greenSquare";
						case 1:
							return "greenCircle";
						case 2:
							return "greenRhomb";					
						case 3:
							return "greenTriangle";		
					}
				}
			}
		}
		return "";
	}


	public void changeBitboard(int position, int destination){
		if((BigInteger.One << position & getRedBitboard()) != 0){
			for(int i = 0 ; i < 4; i++){
				if((BigInteger.One << position & RedPieces[i]) != 0){
					RedPieces[i] -= (BigInteger.One << position);
					RedPieces[i] += (BigInteger.One << destination);
				}
			}
		}
		if((BigInteger.One << position & getBlueBitboard()) != 0){
			for(int i = 0 ; i < 4; i++){
				if((BigInteger.One << position & BluePieces[i]) != 0){
					BluePieces[i] -= (BigInteger.One << position);
					BluePieces[i] += (BigInteger.One << destination);
				}
			}
		}
		if((BigInteger.One << position & getGreenBitboard()) != 0){
			for(int i = 0 ; i < 4; i++){
				if((BigInteger.One << position & GreenPieces[i]) != 0){
					GreenPieces[i] -= (BigInteger.One << position);
					GreenPieces[i] += (BigInteger.One << destination);
				}
			}
		}
		if((BigInteger.One << position & getYellowBitboard()) != 0){
			for(int i = 0 ; i < 4; i++){
				if((BigInteger.One << position & YellowPieces[i]) != 0){
					YellowPieces[i] -= (BigInteger.One << position);
					YellowPieces[i] += (BigInteger.One << destination);
				}
			}
		}
	}


	public int gameEndCondition(){
		if(getBlueBitboard() == BigInteger.Parse("631349420035543940198553354240"))	{
			return 1;
		}
		if(getRedBitboard() == BigInteger.Parse("510"))	{
			return 2;
		}
		if(getGreenBitboard() == BigInteger.Parse("619575073425332063292620800"))	{
			return 3;
		}
		if(getYellowBitboard() == BigInteger.Parse("1210107565354220430296064"))	{
			return 4;
		}
		//631349420035543940198553354240
		return 0;
		
	}
}


