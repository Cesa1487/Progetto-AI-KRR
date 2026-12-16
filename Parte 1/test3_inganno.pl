% File: test3_inganno.pl
num_col(8).
num_righe(8).

iniziale(pos(4,1)).
finale(pos(4,8)).
finale(pos(8,1)).

% Trappola a U che attira l'euristica verso est
occupata(pos(2,3)).
occupata(pos(2,4)).
occupata(pos(2,5)).
occupata(pos(2,6)).
occupata(pos(3,6)).
occupata(pos(4,6)).
occupata(pos(5,6)).
occupata(pos(6,6)).
occupata(pos(6,5)).
occupata(pos(6,4)).
occupata(pos(6,3)).