% File: test4_serpentina8x8.pl
num_col(8).
num_righe(8).

iniziale(pos(1,1)).
finale(pos(8,8)).
finale(pos(6,1)).

% Barriera 1 (riga 2, lascia varco a destra col 7-8)
occupata(pos(2,1)). occupata(pos(2,2)). occupata(pos(2,3)).
occupata(pos(2,4)). occupata(pos(2,5)). occupata(pos(2,6)).

% Barriera 2 (riga 4, lascia varco a sinistra col 1-2)
occupata(pos(4,3)). occupata(pos(4,4)). occupata(pos(4,5)).
occupata(pos(4,6)). occupata(pos(4,7)). occupata(pos(4,8)).

% Barriera 3 (riga 6, lascia G2 in (6,1) e varco a destra col 7-8)
occupata(pos(6,2)). occupata(pos(6,3)). occupata(pos(6,4)).
occupata(pos(6,5)). occupata(pos(6,6)).

% Ostacolo finale (riga 8, sbarra la strada diretta verso G1)
occupata(pos(8,3)). occupata(pos(8,4)). occupata(pos(8,5)).