using Godot;
using System;
using System.Numerics;

public partial class GeneratePath : Node
{
	// Called when the node enters the scene tree for the first time.
	public override void _Ready()
	{
	}

	// Called every frame. 'delta' is the elapsed time since the previous frame.
	public override void _Process(double delta)
	{
	}

	//Red
	//Blue
	//Yellow
	//Green
	public BigInteger Squarepath(int squarePositon, BigInteger fullBoard, String color){
		BigInteger legalMoves = 0;

		
		//short moves
		//right
		if(((BigInteger.One << squarePositon - 1) & fullBoard ) == 0 & (squarePositon%10 > 1 || ((squarePositon%10 > 0) & color == "yellow"))){
			legalMoves |=  shortRight(squarePositon,fullBoard);
		}
		//left
		if((BigInteger.One << squarePositon + 1  & fullBoard) == 0 & (squarePositon%10 < 8 ||  ((squarePositon%10 < 9) & color == "green"))){
			legalMoves |=  shortLeft(squarePositon,fullBoard);
		}
		//up
		if((BigInteger.One << squarePositon + 10 & fullBoard) == 0 & (squarePositon + 10 < 90 || (squarePositon + 10 < 99 & color == "blue"))){
			legalMoves |=  shortUp(squarePositon,fullBoard);
		}
		//down
		if((BigInteger.One << squarePositon - 10  & fullBoard) == 0 & (squarePositon- 10 > 9 || (squarePositon- 10 > 0 & color == "red"))){
			legalMoves |=  shortDown(squarePositon,fullBoard);
		}

		// jumps
		int tmp = rightJump(squarePositon,fullBoard);
		if(tmp != 0){
			legalMoves |= BigInteger.One << (squarePositon - tmp);
		}
		tmp = leftJump(squarePositon,fullBoard);
		if(tmp != 0){
			legalMoves |= BigInteger.One << (squarePositon + tmp);
		}
		tmp = upJump(squarePositon,fullBoard);
		if(tmp != 0){
			legalMoves |= BigInteger.One << (squarePositon + tmp);
		}
		tmp = downJump(squarePositon,fullBoard);
		if(tmp != 0){
			legalMoves |= BigInteger.One << (squarePositon - tmp);
		}
		

		return legalMoves;
	}
	
	public BigInteger rhombPath(int squarePositon, BigInteger fullBoard,String color){

		BigInteger legalMoves = 0;
		//short moves
		// top right
		if(((BigInteger.One << squarePositon + 9) & fullBoard ) == 0 
		& ((squarePositon%10 > 1 || ((squarePositon%10 > 0) & color == "yellow"))
		& (squarePositon + 10 < 90 || (squarePositon + 10 < 99 & color == "blue")))){
			legalMoves |=  shortTopRight(squarePositon,fullBoard);
		}
		//top left
		if((BigInteger.One << squarePositon + 11  & fullBoard) == 0 
		& (squarePositon%10 < 8 ||  ((squarePositon%10 < 9) & color == "green")) 
		& (squarePositon + 10 < 90 || (squarePositon + 10 < 99 & color == "blue"))){
			legalMoves |=  shortTopLeft(squarePositon,fullBoard);
		}
		//lower right
		if((BigInteger.One << squarePositon - 11 & fullBoard) == 0 
		& ((squarePositon%10 > 1 || ((squarePositon%10 > 0) & color == "yellow")) 
		& (squarePositon- 10 > 9 || (squarePositon- 10 > 0 & color == "red")))){
			legalMoves |=  shortLowerRight(squarePositon,fullBoard);
		}
		//lower left
		if((BigInteger.One << squarePositon - 9  & fullBoard) == 0 
		& (squarePositon%10 < 8 ||  ((squarePositon%10 < 9) & color == "green")) 
		& (squarePositon- 10 > 9 || (squarePositon- 10 > 0 & color == "red"))){
			legalMoves |=  shortLowerLeft(squarePositon,fullBoard);
		}

		//jumps
		int tmp = topRightJump(squarePositon,fullBoard);
		if(tmp != 0){
			legalMoves |= BigInteger.One << (squarePositon + tmp);
		}
		tmp = topLeftJump(squarePositon,fullBoard);
		if(tmp != 0){
			legalMoves |= BigInteger.One << (squarePositon + tmp);
		}
		tmp = lowerLeftJump(squarePositon,fullBoard);
		if(tmp != 0){
			legalMoves |= BigInteger.One << (squarePositon - tmp);
		}
		tmp = lowerRightJump(squarePositon,fullBoard);
		if(tmp != 0){
			legalMoves |= BigInteger.One << (squarePositon - tmp);
		}

		return legalMoves;
	}

	//finaly easier one
	public BigInteger circlePath(int squarePositon, BigInteger fullBoard,String color){
		return Squarepath(squarePositon, fullBoard,color) + rhombPath(squarePositon, fullBoard,color);
	}

	public BigInteger BlueTrianglePath(int squarePositon, BigInteger fullBoard){
		BigInteger legalMoves = 0;
		// short moves
		// top right
		if(((BigInteger.One << squarePositon + 9) & fullBoard ) == 0 
		& ((squarePositon%10 > 0))
		& (squarePositon + 10 < 99 )){
			legalMoves |=  shortTopRight(squarePositon,fullBoard);
		}
		//top left
		if((BigInteger.One << squarePositon + 11  & fullBoard) == 0 
		& (squarePositon%10 < 9) 
		& (squarePositon + 10 < 99 )){
			legalMoves |=  shortTopLeft(squarePositon,fullBoard);
		}
		//down
		if((BigInteger.One << squarePositon - 10  & fullBoard) == 0 
		& (squarePositon- 10 > 0)){
			legalMoves |=  shortDown(squarePositon,fullBoard);
		}
		// jumps
		int tmp = topRightJump(squarePositon,fullBoard);
		if(tmp != 0){
			legalMoves |= BigInteger.One << (squarePositon + tmp);
		}
		tmp = topLeftJump(squarePositon,fullBoard);
		if(tmp != 0){
			legalMoves |= BigInteger.One << (squarePositon + tmp);
		}
		tmp = downJump(squarePositon,fullBoard);
		if(tmp != 0){
			legalMoves |= BigInteger.One << (squarePositon - tmp);
		}

		return legalMoves;
	}

	public BigInteger RedTrianglePath(int squarePositon, BigInteger fullBoard){
		BigInteger legalMoves = 0;
		// short moves
		
		//lower right
		if((BigInteger.One << squarePositon - 11 & fullBoard) == 0 
		& ((squarePositon%10 > 0) ) 
		& (squarePositon- 10 > 0 )){
			legalMoves |=  shortLowerRight(squarePositon,fullBoard);
		}
		//lower left
		if((BigInteger.One << squarePositon - 9  & fullBoard) == 0 
		& (squarePositon%10 < 9) 
		& (squarePositon- 10 > 0)){
			legalMoves |=  shortLowerLeft(squarePositon,fullBoard);
		}
		//up
		if((BigInteger.One << squarePositon + 10 & fullBoard) == 0){
			legalMoves |=  shortUp(squarePositon,fullBoard);
		}

		// jumps
		int tmp = lowerRightJump(squarePositon,fullBoard);
		if(tmp != 0){
			legalMoves |= BigInteger.One << (squarePositon - tmp);
		}
		tmp = lowerLeftJump(squarePositon,fullBoard);
		if(tmp != 0){
			legalMoves |= BigInteger.One << (squarePositon - tmp);
		}
		tmp = upJump(squarePositon,fullBoard);
		if(tmp != 0){
			legalMoves |= BigInteger.One << (squarePositon + tmp);
		}

		return legalMoves;
	}

	public BigInteger GreenTrianglePath(int squarePositon, BigInteger fullBoard){
		BigInteger legalMoves = 0;
		// short moves
		//top left
		if((BigInteger.One << squarePositon + 11  & fullBoard) == 0 
		& (squarePositon%10 < 9) 
		& (squarePositon + 10 < 99)){
			legalMoves |=  shortTopLeft(squarePositon,fullBoard);
		}
		//lower left
		if((BigInteger.One << squarePositon - 9  & fullBoard) == 0 
		& ((squarePositon%10 < 9)) 
		& (squarePositon- 10 > 0)){
			legalMoves |=  shortLowerLeft(squarePositon,fullBoard);
		}
		//right
		if(((BigInteger.One << squarePositon - 1) & fullBoard ) == 0){
			legalMoves |=  shortRight(squarePositon,fullBoard);
		}

		// jumps
		int tmp = topLeftJump(squarePositon,fullBoard);
		if(tmp != 0){
			legalMoves |= BigInteger.One << (squarePositon + tmp);
		}
		tmp = lowerLeftJump(squarePositon,fullBoard);
		if(tmp != 0){
			legalMoves |= BigInteger.One << (squarePositon - tmp);
		}
		tmp = rightJump(squarePositon,fullBoard);
		if(tmp != 0){
			legalMoves |= BigInteger.One << (squarePositon - tmp);
		}

		return legalMoves;
	}

	public BigInteger YellowTrianglePath(int squarePositon, BigInteger fullBoard){
		BigInteger legalMoves = 0;
		// short moves
		// top right
		if(((BigInteger.One << squarePositon + 9) & fullBoard ) == 0 
		& ((squarePositon%10 > 0))
		& (squarePositon + 10 < 99)){
			legalMoves |=  shortTopRight(squarePositon,fullBoard);
		}
		//lower right
		if((BigInteger.One << squarePositon - 11 & fullBoard) == 0 
		& (squarePositon%10 > 0) 
		& (squarePositon- 10 > 0)){
			legalMoves |=  shortLowerRight(squarePositon,fullBoard);
		}
		//left
		//left
		if((BigInteger.One << squarePositon + 1  & fullBoard) == 0 
		& (squarePositon%10 < 8)){
			legalMoves |=  shortLeft(squarePositon,fullBoard);
		}

		// jumps
		int tmp = topRightJump(squarePositon,fullBoard);
		if(tmp != 0){
			legalMoves |= BigInteger.One << (squarePositon + tmp);
		}
		tmp = lowerRightJump(squarePositon,fullBoard);
		if(tmp != 0){
			legalMoves |= BigInteger.One << (squarePositon - tmp);
		}
		tmp = leftJump(squarePositon,fullBoard);
		if(tmp != 0){
			legalMoves |= BigInteger.One << (squarePositon + tmp);
		}

		return legalMoves;
	}


	public BigInteger shortUp(int squarePositon, BigInteger fullBoard){
		return (BigInteger.One << squarePositon + 10);
	}

	public BigInteger shortDown(int squarePositon, BigInteger fullBoard){
		return (BigInteger.One << squarePositon - 10);
	}

	public BigInteger shortLeft(int squarePositon, BigInteger fullBoard){
		return  (BigInteger.One << squarePositon + 1);
	}

	public BigInteger shortRight(int squarePositon, BigInteger fullBoard){
		return (BigInteger.One << squarePositon - 1);
	}

	public BigInteger shortTopRight(int squarePositon, BigInteger fullBoard){
		return (BigInteger.One << squarePositon + 9);
	}

	public BigInteger shortTopLeft(int squarePositon, BigInteger fullBoard){
		return (BigInteger.One << squarePositon + 11);
	}

	public BigInteger shortLowerRight(int squarePositon, BigInteger fullBoard){
		return  (BigInteger.One << squarePositon - 11);
	}

	public BigInteger shortLowerLeft(int squarePositon, BigInteger fullBoard){
		return (BigInteger.One << squarePositon - 9);
	}

	public int rightJump(int squarePositon, BigInteger fullBoard){

		for(int i = 1; i < 5 & (squarePositon-i)%10 != 0; i++){
			if(squarePositon%10 - i*2 < 0){
				return 0;
			}
			if((BigInteger.One << (squarePositon - i) & fullBoard) != 0){
				for(int j = 1; j <= i ; j++){
					if((BigInteger.One << squarePositon - i - j & fullBoard) != 0){
						return 0;
					}
				}
				return i*2;
			}
		}
		return 0;
	}

	public int leftJump(int squarePositon, BigInteger fullBoard){

		for(int i = 1; i < 5 & (squarePositon+i)%10 != 9; i++){
			if(squarePositon%10 + i*2 > 10){
				return 0;
			}
			if((BigInteger.One << (squarePositon + i) & fullBoard) != 0){
				for(int j = 1; j <= i ; j++){
					if((BigInteger.One << squarePositon + i + j & fullBoard) != 0){
						return 0;
					}
				}
				return i*2;
			}
		}
		return 0;
	}

	public int upJump(int squarePositon, BigInteger fullBoard){

		for(int i = 10; i < 50 & (squarePositon+i) < 90; i+=10){
			if(squarePositon + i*2 > 99){
				return 0;
			}
			if((BigInteger.One << (squarePositon + i) & fullBoard) != 0){
				for(int j = 10; j <= i ; j+=10){
					if((BigInteger.One << squarePositon + i + j & fullBoard) != 0){
						return 0;
					}
				}
				return i*2;
			}
		}
		return 0;
	}

	public int downJump(int squarePositon, BigInteger fullBoard){

		for(int i = 10; i < 50 & (squarePositon-i) != 0; i+=10){
			if(squarePositon - i*2 < 0){
				return 0;
			}
			if((BigInteger.One << (squarePositon - i) & fullBoard) != 0){
				for(int j = 10; j <= i ; j+=10){
					if((BigInteger.One << squarePositon - i - j & fullBoard) != 0){
						return 0;
					}
				}
				return i*2;
			}
		}
		return 0;
	}

	public int topRightJump(int squarePositon, BigInteger fullBoard){

		for(int i = 9; i < 50 & (squarePositon+i) < 90 & (squarePositon%10-1) > 1; i+=9){
			if(squarePositon + i*2 > 99){
				return 0;
			}
			if((BigInteger.One << (squarePositon + i) & fullBoard) != 0){
				for(int j = 9; j <= i ; j+=9){
					if((BigInteger.One << squarePositon + i + j & fullBoard) != 0){
						return 0;
					}
				}
				return i*2;
			}
		}
		return 0;
	}

	public int topLeftJump(int squarePositon, BigInteger fullBoard){

		for(int i = 11; i < 50 & (squarePositon+i) < 90 & (squarePositon%10+1) < 9; i+=11){
			if(squarePositon + i*2 > 99){
				return 0;
			}
			if((BigInteger.One << (squarePositon + i) & fullBoard) != 0){
				for(int j = 11; j <= i ; j+=11){
					if((BigInteger.One << squarePositon + i + j & fullBoard) != 0){
						return 0;
					}
				}
				return i*2;
			}
		}
		return 0;
	}

	//probalbly can be optimased 
	public int lowerLeftJump(int squarePositon, BigInteger fullBoard){

		for(int i = 9; i < 50 & (squarePositon-i) > 0 & (squarePositon%10+1) < 9; i+=9){
			if(squarePositon - i*2 < 0){
				return 0;
			}
			if((BigInteger.One << (squarePositon - i) & fullBoard) != 0){
				for(int j = 9; j <= i ; j+=9){
					if((BigInteger.One << squarePositon - i - j & fullBoard) != 0){
						return 0;
					}
				}
				return i*2;
			}
		}
		return 0;
	}

	public int lowerRightJump(int squarePositon, BigInteger fullBoard){

		for(int i = 11; i < 50 & (squarePositon-i) > 0 & (squarePositon%10-1) > 1; i+=11){
			if(squarePositon - i*2 < 0){
				return 0;
			}
			if((BigInteger.One << (squarePositon - i) & fullBoard) != 0){
				for(int j = 11; j <= i ; j+=11){
					if((BigInteger.One << squarePositon - i - j & fullBoard) != 0){
						return 0;
					}
				}
				return i*2;
			}
		}
		return 0;
	}

}


