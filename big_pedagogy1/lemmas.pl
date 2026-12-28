% Machine-checked lemmas for big_pedagogy1: each lemma(Name, In, Out) must hold
% for every io(In, Out) pair it is about (see PROOF.md).

lemma(time_round_trip, show_time(T), S) :- run(time(S), T).
lemma(event_round_trip, text(E), S) :- run(parse(S), E).
lemma(parse_round_trip, parse(_), E) :- ( E == not_understood -> true ; run(text(E), S), run(parse(S), E) ).
lemma(shares_add_up, share(T, _), L) :- sum_list(L, T).
lemma(shares_are_even, share(_, _), L) :- max_list(L, Max), min_list(L, Min), Max-Min =< 1.
lemma(hours_are_24, hours(_, _, _), L) :- length(L, 24), forall(member(X, L), X >= 0).
lemma(hours_add_up, hours(ev(_, F, To, N, _, P), C, _), L) :- sum_list(L, S), T is N*C,
    (   P == week -> true                               % see week_adds_up in run_tests.pl
    ;   P == hour -> window(F, To, _, Len), S =:= T*Len
    ;   S =:= T
    ).
lemma(due_once_a_slot, due(ev(_, F, To, _, _, P), _), L) :- length(L, N), sort(L, L),
    forall(member(X, L), between(0, 1439, X)),
    ( P == hour -> window(F, To, _, Len), N =:= Len ; P == week -> N =< 1 ; N =:= 1 ).
lemma(runs_are_enough, runs(N, C), K) :- K*16000 >= N*C.
lemma(no_run_too_many, runs(N, C), K) :- 0 =:= K mod N, (K//N-1)*16000 < C.
lemma(plan_ends_with_item, plan(_, I, _, _), L) :- last(L, [I, _]).
lemma(plan_is_the_shells, plan(_, I, _, Ps), L) :-
    findall(X, member([X, _], L), Xs), msort(Xs, S), shells(I, Ps, Sh), append(Sh, A), msort(A, S).
lemma(plan_in_multiples, plan(N, _, _, _), L) :- forall(member([_, K], L), ( K >= N, 0 =:= K mod N )).
lemma(plan_furthest_first, plan(_, I, _, Ps), L) :-
    shells(I, Ps, Sh), findall(D, ( member([X, _], L), nth0(D, Sh, Is), memberchk(X, Is) ), Ds), msort(Ds, Up), reverse(Up, Ds).
lemma(turn_is_an_item, turn(_, Is), X) :- memberchk(X, Is).
lemma(others_are_other, others(Is, Today), L) :-
    ( L == Is -> true ; forall(member(X, L), ( memberchk(X, Is), \+ memberchk(X, Today) )) ).
lemma(shells_no_repeats, shells(_, _), L) :- append(L, All), sort(All, S), same_length(All, S).
lemma(shells_are_needed, shells(_, Ps), L) :-
    forall(( nextto(A, B, L), member(Y, B) ), ( member(X, A), memberchk([X, Y], Ps) )).
lemma(shells_complete, shells(_, Ps), L) :-
    append(L, All), forall(( member(X, All), member([X, Y], Ps) ), memberchk(Y, All)).
lemma(tally_in_dictionary, tally(_, D), L) :- forall(member([W, N], L), ( memberchk(W, D), N > 0 )).
