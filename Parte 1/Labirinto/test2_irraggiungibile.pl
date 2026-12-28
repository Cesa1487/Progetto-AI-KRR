% File: test2_irraggiungibile.pl
num_col(5).
num_righe(5).

iniziale(pos(1,1)).
finale(pos(5,5)).
finale(pos(1,5)).

% Muro continuo che taglia in due la griglia (nessun passaggio ortogonale né diagonale)
occupata(pos(1,3)).
occupata(pos(2,3)).
occupata(pos(3,3)).
occupata(pos(4,3)).
occupata(pos(5,3)).