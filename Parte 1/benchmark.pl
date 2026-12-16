costo_cammino([], 0).
costo_cammino([Az|Resto], Totale) :-
    costo(Az, C),
    costo_cammino(Resto, Parziale),
    Totale is C + Parziale.
