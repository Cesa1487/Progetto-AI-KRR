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

sostituisci([_|Tail],1,X,[X|Tail]):-!.
sostituisci([Head|Tail],N,X,[Head|NewTail]):-
    N1 is N-1,
    sostituisci(Tail,N1,X,NewTail).

trasforma(su,Stato,NuovoStato):-
    nth1(I,Stato,0),
    casella(I,Riga,Colonna),
    RigaSopra is Riga-1,
    casella(J,RigaSopra,Colonna),
    nth1(J,Stato,Tessera),
    sostituisci(Stato,I,Tessera,Temp),
    sostituisci(Temp,J,0,NuovoStato).

trasforma(giu,Stato,NuovoStato):-
    nth1(I,Stato,0),
    casella(I,Riga,Colonna),
    RigaSotto is Riga+1,
    casella(J,RigaSotto,Colonna),
    nth1(J,Stato,Tessera),
    sostituisci(Stato,I,Tessera,Temp),
    sostituisci(Temp,J,0,NuovoStato).

trasforma(destra,Stato,NuovoStato):-
    nth1(I,Stato,0),
    casella(I,Riga,Colonna),
    ColonnaDestra is Colonna+1,
    casella(J,Riga,ColonnaDestra),
    nth1(J,Stato,Tessera),
    sostituisci(Stato,I,Tessera,Temp),
    sostituisci(Temp,J,0,NuovoStato).
    
trasforma(sinistra,Stato,NuovoStato):-
    nth1(I,Stato,0),
    casella(I,Riga,Colonna),
    ColonnaSinistra is Colonna-1,
    casella(J,Riga,ColonnaSinistra),
    nth1(J,Stato,Tessera),
    sostituisci(Stato,I,Tessera,Temp),
    sostituisci(Temp,J,0,NuovoStato).

% costo(Azione, Costo)
costo(su, 1).
costo(giu, 1).
costo(destra, 1).
costo(sinistra, 1).