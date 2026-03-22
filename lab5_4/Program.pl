hyp1(A, B, C) :- 
    (A =:= 1 -> (B =:= 1, C =:= 1) ; true).
hyp2(A, _, C) :- 
    A =:= C.
hyp3(_, B, C) :- 
    (C =:= 1 -> B =:= 1 ; true).
variant(0).
variant(1).

check_combination(A, B, C) :-
    variant(A), variant(B), variant(C),
    (hyp1(A, B, C) -> V1 = 1 ; V1 = 0),
    (hyp2(A, B, C) -> V2 = 1 ; V2 = 0),
    (hyp3(A, B, C) -> V3 = 1 ; V3 = 0),
    
    TotalScore is V1 + V2 + V3,
    TotalScore =:= 2,
    
    nwrite('--- Found the correct solution ---'), nl,
    format('Department A: ~d~n', [A]),
    format('Department B: ~d~n', [B]),
    format('Department C: ~d~n', [C]),
    format('Hypothesis status: [H1:~d, H2:~d, H3:~d]~n', [V1, V2, V3]).

start :-
    write('Searching for the case where 1 hypothesis is FALSE...'), nl,
    findall(_, check_combination(_, _, _), _),
    halt.

:- initialization(start).