:- dynamic min_tagliato/1.

% dfs_ida(Stato, Azioni, Visitati, G, Soglia)
dfs_ida(S,_,_,G,Soglia):-
    euristica(S, H),
    F is G + H,
    F > Soglia,!,
    aggiorna_min(F),
    fail.
dfs_ida(S,[],_,_,_):-finale(S),!.
dfs_ida(S,[Azione|ListaAzioni],Visitati,G,Soglia):-
    applicabile(Azione,S),
    trasforma(Azione,S,SNuovo),
    \+member(SNuovo,Visitati),
    costo(Azione,C),
    GNuovo is G + C,
    dfs_ida(SNuovo,ListaAzioni,[S|Visitati],GNuovo,Soglia).

% aggiorna_min(F)
aggiorna_min(F):-
    min_tagliato(Min),
    (Min == inf ; F < Min),!,
    retract(min_tagliato(Min)),
    assertz(min_tagliato(F)).
aggiorna_min(_).

ida(Soluzione):-
    iniziale(S),
    euristica(S,H),
    iterative_deepening_ida(S,Soluzione,H).

iterative_deepening_ida(S,Soluzione,Soglia):-
    retractall(min_tagliato(_)),
    assertz(min_tagliato(inf)),
    dfs_ida(S,Soluzione,[],0,Soglia),!.
iterative_deepening_ida(S,Soluzione,_):-
    min_tagliato(NuovaSoglia),
    NuovaSoglia\==inf,
    iterative_deepening_ida(S,Soluzione,NuovaSoglia).