% manhattan(Pos1, Pos2, D)
manhattan(pos(R1,C1), pos(R2,C2), D):-
D is abs(R1-R2) + abs(C1-C2).

% euristica(Stato, H)
euristica(S, H):-
findall(D, (finale(U), manhattan(S, U, D)), Distanze),
min_list(Distanze, H).