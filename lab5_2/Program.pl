ends_with(X, D) :-
    AbsoluteX is abs(X),
    LastDigit is AbsoluteX mod 10,
    LastDigit =:= D.


sum_with_digit([], _, 0).
sum_with_digit([H|T], D, Sum) :-
    number(H),
    ends_with(H, D),
    !,
    sum_with_digit(T, D, SubSum),
    Sum is H + SubSum.

sum_with_digit([_|T], D, Sum) :-
    sum_with_digit(T, D, Sum).


safe_read(Result) :-
    catch(read(Result), _, Result = error_flag).

start :-
    write('Enter list (Example: [12, 25, 32].):\n'),
    safe_read(List),
    
    write('Enter target digit (Example: 2.):\n'),
    safe_read(Digit),

    (   List \= error_flag, Digit \= error_flag, is_list(List), number(Digit) -> 
        sum_with_digit(List, Digit, Result),
        nl,
        format('List: ~w~n', [List]),
        format('Digit: ~d~n', [Digit]),
        format('Sum: ~d~n', [Result])
    ;   nl, write('Error: Invalid input format! Check dots, brackets and numbers.\n')
    ),
    halt.

:- initialization(start).