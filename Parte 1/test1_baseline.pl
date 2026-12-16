% File: test1_baseline.pl
num_col(6).
num_righe(6).

iniziale(pos(1,1)).
finale(pos(1,5)).
finale(pos(6,6)).

% Gabbia intorno a pos(1,5) che blocca sia passi cardinali che diagonali
occupata(pos(1,4)).
occupata(pos(2,4)).
occupata(pos(2,5)).
occupata(pos(2,6)).

% Ostacolo a spigolo (non attraversabile in diagonale da pos(3,3) a pos(4,4))
occupata(pos(3,4)).
occupata(pos(4,3)).