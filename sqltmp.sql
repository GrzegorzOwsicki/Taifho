CREATE TABLE IF NOT EXISTS public.players
(
    id serial PRIMARY KEY,
    name varchar(50) NOT NULL,
	password varchar(50) NOT NULL
)

CREATE TABLE IF NOT EXISTS public.games
(
    id serial PRIMARY KEY,
    winner INTEGER REFERENCES players(id),
    movelist text,
    endposition varchar(256)
)

CREATE TABLE IF NOT EXISTS public.playerGame(
	ID serial primary key,
	player integer references players(ID) NOT NULL,
	game   integer REFERENCES games(ID) NOT NULL
)

i