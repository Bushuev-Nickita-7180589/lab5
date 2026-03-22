count_digits(0, 1) :- !.
count_digits(N, Count) :-
    N \= 0,
    PositiveN is abs(N),
    calculate(PositiveN, Count).

calculate(0, 0) :- !.
calculate(N, Count) :-
    NextN is N // 10,
    calculate(NextN, SubCount),
    Count is SubCount + 1.

compare_numbers(N1, N2) :-
    count_digits(N1, C1),
    count_digits(N2, C2),
    format('Number ~w: ~d digits.~n', [N1, C1]),
    format('Number ~w: ~d digits.~n', [N2, C2]),
    (   C1 > C2 -> format('Result: The first number has more digits.~n', [])
    ;   C2 > C1 -> format('Result: The second number has more digits.~n', [])
    ;   format('Result: Both have the same number of digits.~n', [])
    ).

get_number(N) :-
    catch(read(X), _, fail), 
    (   number(X) -> N = X
    ;   write('Error: Invalid input (not a number or missing dot).'), nl, fail
    ).

start :-
    write('Enter numbers (Example: 123. 45.)'), nl,
    (   get_number(N1), get_number(N2) -> 
        compare_numbers(N1, N2)
    ;   write('Program stopped due to invalid input.'), nl
    ),
    halt.

:- initialization(start).