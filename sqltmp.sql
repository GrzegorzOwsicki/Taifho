CREATE TABLE IF NOT EXISTS public.player
(
    ID serial primary key,
    NAME varchar(50) NOT NULL
)

insert into player(name) values('test2');

select * from player;

CREATE TABLE IF NOT EXISTS public.games
(
	ID serial primary key,
	data date,
	winner integer references player(ID),
	movelist "text",
	endPosition varchar(256)
)
insert into games(data,winner,movelist,endPosition) values('2024-12-12',1,'test','test');
insert into playerGame(player,game) values(2,1);
CREATE TABLE IF NOT EXISTS public.playerGame(
	ID serial primary key,
	player integer references player(ID) NOT NULL,
	game   integer REFERENCES games(ID) NOT NULL
)



CREATE OR REPLACE PROCEDURE public.selectGame(
	IN gameID integer)
LANGUAGE 'sql'

BEGIN ATOMIC
	RETURN  QUERY select player.name,
	games.ID,
	data,
	movelist,
	endPosition,
	(select name from player where player.ID = winner) as winner 
	from player 
	join playerGame on player.ID = playerGame.player
	join games on playerGame.game = games.ID
	where games.ID = 1;
END;

select * from  selectGame(1);
call selectGame(1);