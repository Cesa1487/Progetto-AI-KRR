% dfs_ida(Stato, Azioni, Visitati, G, Soglia)
dfs_ida(S,[],_,G,Soglia):-finale(S),
euristica(S, H),
F is G + H,
F =< Soglia,!.
dfs_ida(S,[Azione|ListaAzioni],Visitati,G,Soglia):-
    euristica(S, H),
    F is G + H, 
    F =< Soglia,
    applicabile(Azione,S),
    trasforma(Azione,S,SNuovo),
    \+member(SNuovo,Visitati),
    costo(Azione,C),
    GNuovo is G + C,
    dfs_ida(SNuovo,ListaAzioni,[S|Visitati],GNuovo,Soglia).

% tagliato(Stato, Visitati, G, Soglia, F)
tagliato(S,_,G,Soglia,F):-
    euristica(S,H),
    F is G + H,
    F > Soglia.
tagliato(S,Visitati,G,Soglia,F):-
    euristica(S,H),
    FS is G + H,
    FS =< Soglia,
    applicabile(Azione,S),
    trasforma(Azione,S,SNuovo),
    \+member(SNuovo,Visitati),
    costo(Azione,C),
    GNuovo is G + C,
    tagliato(SNuovo,[S|Visitati],GNuovo,Soglia,F).

ida(Soluzione):-
    iniziale(S),
    euristica(S,H),
    iterative_deepening_ida(S,Soluzione,H).

iterative_deepening_ida(S,Soluzione,Soglia):-
    dfs_ida(S,Soluzione,[],0,Soglia),!.
iterative_deepening_ida(S,Soluzione,Soglia):-
    findall(F,tagliato(S,[],0,Soglia,F),ListaF),
    ListaF\=[],
    min_list(ListaF,NuovaSoglia),
    iterative_deepening_ida(S,Soluzione,NuovaSoglia).