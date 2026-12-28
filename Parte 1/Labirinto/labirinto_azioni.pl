% applicabile(Azione,Stato)
applicabile(nord,pos(Riga,Colonna)):-
    Riga > 1,
    RigaSopra is Riga-1,
    \+occupata(pos(RigaSopra,Colonna)).

applicabile(sud,pos(Riga,Colonna)):-
    num_righe(N),
    Riga < N,
    RigaSotto is Riga+1,
    \+occupata(pos(RigaSotto,Colonna)).

applicabile(est,pos(Riga,Colonna)):-
    num_col(N),
    Colonna < N,
    ColonnaDx is Colonna+1,
    \+occupata(pos(Riga,ColonnaDx)).

applicabile(ovest,pos(Riga,Colonna)):-
    Colonna > 1,
    ColonnaSx is Colonna-1,
    \+occupata(pos(Riga,ColonnaSx)).

applicabile(nordEst,pos(Riga,Colonna)):-
    num_col(N),
    Riga > 1, Colonna < N,
    RigaSopra is Riga-1, ColonnaDx is Colonna+1,
    \+occupata(pos(RigaSopra,Colonna)),
    \+occupata(pos(Riga,ColonnaDx)),
    \+occupata(pos(RigaSopra,ColonnaDx)).
  
applicabile(nordOvest,pos(Riga,Colonna)):-
    Riga > 1, Colonna > 1,
    RigaSopra is Riga-1, ColonnaSx is Colonna-1,
    \+occupata(pos(RigaSopra,Colonna)),
    \+occupata(pos(Riga,ColonnaSx)),
    \+occupata(pos(RigaSopra,ColonnaSx)).

applicabile(sudEst,pos(Riga,Colonna)):-
    num_righe(N), num_col(M),
    Riga < N, Colonna < M,
    RigaSotto is Riga+1, ColonnaDx is Colonna+1,
    \+occupata(pos(RigaSotto,Colonna)),
    \+occupata(pos(Riga,ColonnaDx)),
    \+occupata(pos(RigaSotto,ColonnaDx)).

applicabile(sudOvest,pos(Riga,Colonna)):-
    num_righe(N), 
    Riga < N, Colonna > 1,
    RigaSotto is Riga+1, ColonnaSx is Colonna-1,
    \+occupata(pos(RigaSotto,Colonna)),
    \+occupata(pos(Riga,ColonnaSx)),
    \+occupata(pos(RigaSotto,ColonnaSx)).


% trasforma(Azione,StatoIniziale,StatoFinale)
trasforma(nord,pos(Riga,Colonna),pos(RigaSopra,Colonna)):-RigaSopra is Riga-1.
trasforma(sud,pos(Riga,Colonna),pos(RigaSotto,Colonna)):-RigaSotto is Riga+1.
trasforma(est,pos(Riga,Colonna),pos(Riga,ColonnaDx)):-ColonnaDx is Colonna+1.
trasforma(ovest,pos(Riga,Colonna),pos(Riga,ColonnaSx)):-ColonnaSx is Colonna-1.

trasforma(nordEst,pos(Riga,Colonna),pos(RigaSopra,ColonnaDx)):-RigaSopra is Riga-1, ColonnaDx is Colonna+1.
trasforma(nordOvest,pos(Riga,Colonna),pos(RigaSopra,ColonnaSx)):-RigaSopra is Riga-1, ColonnaSx is Colonna-1.
trasforma(sudEst,pos(Riga,Colonna),pos(RigaSotto,ColonnaDx)):-RigaSotto is Riga+1, ColonnaDx is Colonna+1.
trasforma(sudOvest,pos(Riga,Colonna),pos(RigaSotto,ColonnaSx)):-RigaSotto is Riga+1,ColonnaSx is Colonna-1.

% costo(Azione, Costo)
costo(nord, 1).
costo(sud, 1).
costo(est, 2).
costo(ovest, 2).

costo(nordEst, 2).
costo(nordOvest, 2).
costo(sudEst, 2).
costo(sudOvest, 2).