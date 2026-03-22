is_member(X, [X|_]) :- !.
is_member(X, [_|T]) :- is_member(X, T).

make_set([], []).
make_set([H|T], Result) :-
    is_member(H, T),
    !,
    make_set(T, Result).
make_set([H|T], [H|Result]) :-
    make_set(T, Result).

union_sets(List1, List2, FinalUnion) :-
    make_set(List1, Set1),
    make_set(List2, Set2),
    append(Set1, Set2, Combined),
    make_set(Combined, FinalUnion).

get_list(List, Name) :-
    format('Enter ~w (Example: [1, 2, 1].): ', [Name]), nl,
    catch(read(S), _, S = error_flag),
    (   is_list(S) -> List = S 
    ;   write('Error: This is not a list!\n'), fail 
    ).

start :-
    (   get_list(L1, 'first list'), 
        get_list(L2, 'second list') -> 
        
        union_sets(L1, L2, Result),
        
        nl,
        write('--- Results ---\n'),
        format('Source List 1: ~w~n', [L1]),
        format('Source List 2: ~w~n', [L2]),
        format('Union Set:     ~w~n', [Result])
    ;   
        nl, write('Calculation aborted due to input error.\n')
    ),
    halt.

:- initialization(start).