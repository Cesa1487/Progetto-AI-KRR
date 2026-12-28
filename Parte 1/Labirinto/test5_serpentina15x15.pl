% File: test5_serpentina15x15.pl
num_col(15).
num_righe(15).

iniziale(pos(1,1)).
finale(pos(15,15)).
finale(pos(13,2)).

% Barriera 1 (riga 3, lascia varco a destra)
occupata(pos(3,1)). occupata(pos(3,2)). occupata(pos(3,3)). occupata(pos(3,4)).
occupata(pos(3,5)). occupata(pos(3,6)). occupata(pos(3,7)). occupata(pos(3,8)).
occupata(pos(3,9)). occupata(pos(3,10)). occupata(pos(3,11)). occupata(pos(3,12)).

% Barriera 2 (riga 6, lascia varco a sinistra)
occupata(pos(6,4)). occupata(pos(6,5)). occupata(pos(6,6)). occupata(pos(6,7)).
occupata(pos(6,8)). occupata(pos(6,9)). occupata(pos(6,10)). occupata(pos(6,11)).
occupata(pos(6,12)). occupata(pos(6,13)). occupata(pos(6,14)). occupata(pos(6,15)).

% Barriera 3 (riga 9, lascia varco a destra + blocco diagonale)
occupata(pos(9,1)). occupata(pos(9,2)). occupata(pos(9,3)). occupata(pos(9,4)).
occupata(pos(9,5)). occupata(pos(9,6)). occupata(pos(9,7)). occupata(pos(9,8)).
occupata(pos(9,9)). occupata(pos(9,10)). occupata(pos(9,11)). occupata(pos(9,12)).
occupata(pos(8,13)).

% Barriera 4 (riga 12, isola quasi del tutto finale(pos(13,2)))
occupata(pos(12,2)). occupata(pos(12,3)). occupata(pos(12,4)). occupata(pos(12,5)).
occupata(pos(12,6)). occupata(pos(12,7)). occupata(pos(12,8)). occupata(pos(12,9)).
occupata(pos(12,10)). occupata(pos(12,11)). occupata(pos(12,12)). occupata(pos(12,13)).
occupata(pos(13,3)). occupata(pos(14,3)).