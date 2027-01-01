% inversioni(Stato, N)
inversioni(Stato, N) :-
    findall(X, (member(X, Stato), X \== 0), Tessere),
    findall(A-B, (nth1(I, Tessere, A), nth1(J, Tessere, B), I < J, A > B), Coppie),
    length(Coppie, N).

% risolvibile(Stato)
risolvibile(Stato) :-
    inversioni(Stato, N),
    N mod 2 =:= 0.

