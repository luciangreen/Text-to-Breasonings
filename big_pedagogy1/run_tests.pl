%% big_pedagogy1: tests and proof checks. Usage: swipl big_pedagogy1/run_tests.pl
:- use_module(library(main)).
:- load_files('../big_pedagogy1.pl', [if(true)]).
:- consult(io).
:- consult(lemmas).

io_ok(I-O) :- findall(R, run(I, R), Rs), Rs = [R1], R1 == O.

lemma_about(L, In) :- clause(lemma(L, In, _), _).
lemma_holds(Ps, L) :-
    findall(I-O, ( member(I-O, Ps), \+ \+ lemma_about(L, I) ), Qs), Qs \== [],
    forall(member(I-O, Qs), once(lemma(L, I, O))).

%% every case, not samples
every(all_1440_times_round_trip) :-
    forall(between(0, 1439, T), ( show_time(T, S), findall(X, run(time(S), X), [T]) )).
every(all_shares_add_up) :-
    forall(( between(0, 300, T), between(1, 168, N) ),
           ( shares(T, N, L), sum_list(L, T), max_list(L, A), min_list(L, B), A-B =< 1 )).
every(week_adds_up) :-
    forall(member(C, [1, 80, 250, 16000]),
           ( findall(X, ( between(1, 7, D), event_hours(ev(every, none, none, 1, a, week), C, D, L), member(X, L) ), Xs),
             sum_list(Xs, C) )).

test :-
    findall(I-O, io(I, O), Ps), length(Ps, N), partition(io_ok, Ps, Good, Bad), length(Good, G),
    format("big_pedagogy1: ~w/~w io pairs passed (correct and deterministic)~n", [G, N]),
    forall(member(I-O, Bad), ( findall(R, run(I, R), Rs), format("  FAIL: ~q~n    expected ~q~n    got ~q~n", [I, O, Rs]) )),
    findall(L, clause(lemma(L, _, _), _), Ls), partition(lemma_holds(Ps), Ls, Held, Fell),
    length(Ls, NL), length(Held, NH), format("big_pedagogy1: ~w/~w lemmas hold ~w~n", [NH, NL, Fell]),
    findall(E, clause(every(E), _), Es), partition([E]>>once(every(E)), Es, EH, EF),
    length(Es, NE), length(EH, NEH), format("big_pedagogy1: ~w/~w exhaustive checks hold ~w~n", [NEH, NE, EF]),
    (   G =:= 200, N =:= 200, NH =:= NL, NEH =:= NE
    ->  format("big_pedagogy1: PROVED~n"), halt(0)
    ;   format("big_pedagogy1: NOT PROVED~n"), halt(1)
    ).

:- initialization((test, halt), main).
