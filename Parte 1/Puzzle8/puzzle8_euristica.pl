distanza_tessera(T,Stato,D):-
    nth1(P,Stato,T),
    casella(P,R1,C1),
    finale(Goal),
    nth1(Q,Goal,T),
    casella(Q,R2,C2),
    D is abs(R1-R2) + abs(C1-C2).

euristica(Stato,H):-
    findall(D,(between(1,8,T),distanza_tessera(T,Stato,D)),Distanze),
    sum_list(Distanze,H).