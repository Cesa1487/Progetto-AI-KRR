applicabile(su,Stato):-
    nth1(I,Stato,0),
    casella(I,Riga,_),
    Riga>1.

applicabile(giu,Stato):-
    nth1(I,Stato,0),
    casella(I,Riga,_),
    Riga<3.

applicabile(destra,Stato):-
    nth1(I,Stato,0),
    casella(I,_,Colonna),
    Colonna<3.

applicabile(sinistra,Stato):-
    nth1(I,Stato,0),
    casella(I,_,Colonna),
    Colonna>1.