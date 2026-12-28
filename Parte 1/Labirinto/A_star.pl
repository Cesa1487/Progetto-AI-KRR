a_star(Soluzione):-
    iniziale(S),
    euristica(S,H),
    ricerca_astar([[H,0,S,[]]], [], Invertita),
    inverti(Invertita,Soluzione).

%casobase
ricerca_astar([[_, _, S, AzToS]|_], _, AzToS) :- finale(S), !.

%scarto dei duplicati che sono gia chiusi
ricerca_astar([[_, _, S, _]|Tail], Visitati, Soluzione) :-
    member(S, Visitati), !,
    ricerca_astar(Tail, Visitati, Soluzione).

ricerca_astar([[F, G, S, AzToS]|Tail], Visitati, Soluzione) :-
    findall(Az, applicabile(Az, S), ListaAzioniApplicabili),
    generaFigli([F, G, S, AzToS], ListaAzioniApplicabili, [S|Visitati], ListaStatiFigli),
    inserisci_tutti(ListaStatiFigli, Tail, NuovaCoda),
    ricerca_astar(NuovaCoda, [S|Visitati], Soluzione).

generaFigli(_, [], _, []).
generaFigli([F, G, S, AzToS], [Az|AltreAzioni], Visitati, [[FNuovo, GNuovo, SNuovo, [Az|AzToS]]|AltriFigli]) :-
    trasforma(Az, S, SNuovo),
    \+ member(SNuovo, Visitati),
    !,
    costo(Az, C),
    GNuovo is G + C,
    euristica(SNuovo, HNuovo),
    FNuovo is GNuovo + HNuovo,
    generaFigli([F, G, S, AzToS], AltreAzioni, Visitati, AltriFigli).
generaFigli(Nodo, [_|AltreAzioni], Visitati, AltriFigli) :-
    generaFigli(Nodo, AltreAzioni, Visitati, AltriFigli).


inserisci_tutti([], Coda, Coda).
inserisci_tutti([Figlio|Altri], Coda, NuovaCoda) :-
    inserisci_ordinato(Figlio, Coda, CodaTemp),
    inserisci_tutti(Altri, CodaTemp, NuovaCoda).

inserisci_ordinato(Nodo, [], [Nodo]).
inserisci_ordinato([F1, G1, S1, Az1], [[F2, G2, S2, Az2]|Tail], [[F1, G1, S1, Az1], [F2, G2, S2, Az2]|Tail]) :-
    F1 =< F2, !.
inserisci_ordinato(Nodo, [Testa|Tail], [Testa|NuovaTail]) :-
    inserisci_ordinato(Nodo, Tail, NuovaTail).

inverti(L,LInv):-invAux(L,[],LInv).
invAux([],Inv,Inv).
invAux([Head|Tail],Temp,Inv):-
    invAux(Tail,[Head|Temp],Inv).