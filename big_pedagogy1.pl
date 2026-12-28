%% big_pedagogy1.pl - shows the breasonings and high distinctions needed each hour, and
%% breasons them out with bc12.pl, one run at a time for each breasoning,
%% after the breasonings that it needs (its shells). While it is running, it also
%% breasons out 16,000 breasonings each second for other breasonings, with the JavaScript app's bc12.
%% Author: Lucian Green, with Claude (Opus 5.6)
%%
%%   swipl big_pedagogy1.pl          prompt, with the status printed on every hour
%%   swipl big_pedagogy1.pl watch    no prompt, 24 hours a day
%%   swipl big_pedagogy1.pl day      print today's 24 hours and stop
%%   swipl big_pedagogy1.pl tally    count the dictionary words in the books and phil again
%%
%% Instructions: https://github.com/luciangreen/Time_Machine/blob/main/big_pedagogy1.md
%% Dictionaries, schedule, tests and proof: big_pedagogy1/

:- set_prolog_flag(encoding, utf8).
:- use_module(library(readutil)).
:- use_module(library(process)).
:- initialization(main, main).

%% ======== 1. Calculations: no files, clock or printing. Proved in big_pedagogy1/PROOF.md

%% An event is ev(Day,From,To,N,Item,Per)
%%   Day  = every ; weekday(1..7) ; date(Y,M,D)       (1 is Monday)
%%   From, To = minutes after midnight, or none
%%   Per  = once ; hour ; day ; week

%% run(+Question,-Answer): the entry point that big_pedagogy1/io.pl tests.

run(time(S), T)              :- time_text(S, T0), !, T = T0.
run(show_time(T), S)         :- show_time(T, S).
run(parse(S), E)             :- ( parse_event(S, E0) -> E = E0 ; E = not_understood ).
run(text(E), S)              :- event_text(E, S).
run(share(Total, Slots), L)  :- shares(Total, Slots, L).
run(hours(E, Count, WD), L)  :- event_hours(E, Count, WD, L).
run(due(E, WD), L)           :- due_minutes(E, WD, L).
run(runs(N, C), K)            :- runs(N, C, K).
run(plan(N, Item, Cs, Ps), L) :- plan(N, Item, Cs, Ps, L).
run(turn(I, Items), X)       :- turn(I, Items, X).
run(others(Items, Today), L) :- others(Items, Today, L).
run(rows(S), R)              :- rows(S, R).
run(count(Item, Counts), C)  :- ( find_count(Item, Counts, _, C0) -> C = C0 ; C = none ).
run(line(N, Item, C), S)     :- line(N, Item, C, S).
run(shells(Item, Pairs), L)  :- shells(Item, Pairs, L).
run(tally(S, Dict), L)       :- words(S, Ws), tally(Ws, Dict, L).

%% ---- Times: "1 PM", "1:30 PM", "1pm", "13:00"

time_text(S, T) :- tokens(S, Ts), phrase(time(T), Ts).

time(T) --> [A, P], { memberchk(P, ["am","pm"]), clock12(A, P, T) }.
time(T) --> [A], { string_concat(B, P, A), memberchk(P, ["am","pm"]), clock12(B, P, T) }.
time(T) --> [A], { split_string(A, ":", "", [HS, MS]), string_length(MS, 2),
                   whole(HS, H), whole(MS, M), H < 24, M < 60, T is H*60+M }.

clock12(S, P, T) :-
    split_string(S, ":", "", Parts),
    (   Parts = [HS] -> M = 0
    ;   Parts = [HS, MS], string_length(MS, 2), whole(MS, M), M < 60
    ),
    whole(HS, H), H >= 1, H =< 12,
    ( P == "pm" -> Add = 720 ; Add = 0 ),
    T is (H mod 12)*60 + M + Add.

show_time(T, S) :-
    H0 is T // 60, M is T mod 60,
    ( H0 >= 12 -> P = "PM" ; P = "AM" ),
    H1 is H0 mod 12, ( H1 =:= 0 -> H = 12 ; H = H1 ),
    (   M =:= 0 -> format(string(S), "~w ~w", [H, P])
    ;   format(string(S), "~w:~|~`0t~d~2+ ~w", [H, M, P])
    ).

%% ---- Schedule lines: [day] [time [to time]] [number] item [per hour/day/week]

parse_event(S, E) :- tokens(S, Ts), phrase(event(E), Ts), sensible(E), !.

event(ev(Day, From, To, N, Item, Per)) -->
    day(Day), times(From, To), [NS], { whole(NS, N) },
    rest(Ws), per(Per), { Ws = [_|_], atomic_list_concat(Ws, ' ', Item) }.

day(weekday(D)) --> [W], { weekday(D, Name), ( W == Name ; sub_string(Name, 0, 3, _, W) ) }, !.
day(date(Y, M, D)) --> [A], { split_string(A, "/", "", [DS, MS, YS]),
    whole(DS, D), whole(MS, M), whole(YS, Y0), ( Y0 < 100 -> Y is 2000+Y0 ; Y = Y0 ),
    M >= 1, M =< 12, days_in(Y, M, Last), D >= 1, D =< Last }, !.
day(every) --> ( ["every", "day"] ; ["daily"] ), !.
day(every) --> [].

times(F, T) --> time(F), ["to"], time(T), !.
times(F, none) --> time(F), !.
times(none, none) --> [].

rest([W|Ws]) --> [W], rest(Ws).
rest([]) --> [].

per(P) --> ["per", W], { member(P, [hour, day, week]), atom_string(P, W) }.
per(once) --> [].

sensible(ev(Day, From, To, N, Item, Per)) :-
    N >= 1,
    sub_atom(Item, 0, 1, _, First), char_type(First, alpha),
    atomic_list_concat([W|_], ' ', Item), \+ memberchk(W, [am, pm]),
    \+ sub_atom(Item, _, _, _, ' per '),
    ( Per == week -> Day == every, From == none ; true ),
    ( To == none -> true ; From =\= To ).

event_text(ev(Day, From, To, N, Item, Per), S) :-
    day_words(Day, D),
    ( From == none -> F = [] ; show_time(From, FS), F = [FS] ),
    ( To == none -> T = [] ; show_time(To, TS), T = ["to", TS] ),
    ( Per == once -> P = [] ; P = ["per", Per] ),
    append([D, F, T, [N, Item], P], Ws),
    atomic_list_concat(Ws, ' ', A), atom_string(A, S).

day_words(every, []).
day_words(weekday(D), [Name]) :- weekday(D, L), string_code(1, L, C0), C is C0-32,
    sub_string(L, 1, _, 0, R), string_codes(CS, [C]), string_concat(CS, R, Name).
day_words(date(Y, M, D), [S]) :- format(string(S), "~w/~w/~w", [D, M, Y]).

weekday(1, "monday").   weekday(2, "tuesday"). weekday(3, "wednesday").
weekday(4, "thursday"). weekday(5, "friday").  weekday(6, "saturday").
weekday(7, "sunday").

days_in(Y, 2, D) :- !,
    ( ( Y mod 4 =:= 0, Y mod 100 =\= 0 ; Y mod 400 =:= 0 ) -> D = 29 ; D = 28 ).
days_in(_, M, D) :- ( memberchk(M, [4,6,9,11]) -> D = 30 ; D = 31 ).

tokens(S0, Ts) :-
    string_lower(S0, S), split_string(S, " \t\r\n", " \t\r\n", T0), exclude(==(""), T0, Ts).

whole(S, N) :- string_codes(S, Cs), Cs = [_|_], forall(member(C, Cs), between(0'0, 0'9, C)),
    number_codes(N, Cs).

%% ---- Sharing a total over hours. The shares always add up to the total.

share(Total, Slots, I, S) :- S is Total*(I+1)//Slots - Total*I//Slots.

shares(Total, Slots, L) :-
    Last is Slots-1, numlist(0, Last, Is), maplist(share(Total, Slots), Is, L).

%% event_hours(+Event,+Count,+Weekday,-L): L is the breasonings needed in each
%% of the 24 hours of a day. (event_today/2 decides whether the event is on that day.)

event_hours(ev(_, From, To, N, _, Per), Count, WD, L) :-
    Total is N*Count, numlist(0, 23, Hs),
    maplist(event_hour(Per, From, To, Total, WD), Hs, L).

event_hour(week, _, _, Total, WD, H, S) :- !, I is (WD-1)*24+H, share(Total, 168, I, S).
event_hour(Per, From, To, Total, _, H, S) :-
    window(From, To, Start, Len), I is (H-Start) mod 24,
    (   I >= Len -> S = 0
    ;   Per == hour -> S = Total
    ;   share(Total, Len, I, S)
    ).

window(none, _, 0, 24) :- !.
window(From, none, Start, 1) :- !, Start is From//60.
window(From, To, Start, Len) :-
    Start is From//60, Minutes is (To-From) mod 1440,
    Len is min(24, (From mod 60 + Minutes + 59)//60).

%% due_minutes(+Event,+Weekday,-Minutes): when an event is breasoned out on its day.
%% At its time; or 12 AM without a time (Monday for per week); or in every hour for per hour.

due_minutes(ev(_, _, _, _, _, week), WD, L) :- !, ( WD =:= 1 -> L = [0] ; L = [] ).
due_minutes(ev(_, From, To, _, _, Per), _, L) :-
    window(From, To, Start, Len), ( From == none -> First = 0 ; First = From ),
    (   Per == hour, Len > 1
    ->  Last is Len-1, numlist(1, Last, Is), maplist(later_hour(Start), Is, L0), sort([First|L0], L)
    ;   L = [First]
    ).
later_hour(Start, I, T) :- T is ((Start+I) mod 24)*60.

event_today(ev(every, _, _, _, _, _), _, _).
event_today(ev(weekday(D), _, _, _, _, _), _, D).
event_today(ev(date(Y, M, D), _, _, _, _, _), date(Y, M, D), _).

%% runs(+N,+Count,-K): one bc12 is 16,000 breasonings (4*50 As). Each of the N has its own
%% runs, enough for its count: 2 meditation at 16,000 each is 2 runs.

bc12_breasonings(16000).
runs(N, C, K) :- bc12_breasonings(B), K is N*((C+B-1)//B).

%% others(+Items,+Today,-Others): the items that are not needed today, or all if there are none
%% turn(+I,+Items,-Item): second number I is for this item; the items take turns

others(Items, Today, L) :-
    exclude([X]>>memberchk(X, Today), Items, L0), ( L0 == [] -> L = Items ; L = L0 ).
turn(I, Items, X) :- length(Items, N), J is I mod N, nth0(J, Items, X), !.

%% ---- Dictionaries: [[meditation,16000],[sales,16000]]
%% Same shape as brdict1.txt. Words need no quotes and may contain spaces.
%% 200*80 may be written in place of 16000.

rows(S, Rows) :-
    split_string(S, "[", "", Parts),
    findall(Row, ( member(P, Parts), row(P, Row) ), Rows).

row(P, Row) :-
    once(sub_string(P, B, 1, _, "]")), B > 0, sub_string(P, 0, B, _, In),
    split_string(In, ",", " \t\r\n'\"", Fs), maplist(field, Fs, Row).

field(S, V) :- string_code(1, S, C), between(0'0, 0'9, C), product(S, V), !.
field(S, V) :- atom_string(V, S).

product(S, V) :- split_string(S, "*", " ", Fs), maplist(plain_number, Fs, Ns), foldl(times_, Ns, 1, V).
times_(X, Y, Z) :- Z is Y*X.
plain_number(S, N) :- string_codes(S, Cs), Cs = [_|_],
    forall(member(C, Cs), ( between(0'0, 0'9, C) ; C == 0'. )),
    catch(number_codes(N, Cs), _, fail).

%% find_count(+Item,+Counts,-Name,-Count): "sale" finds sales, "bots" finds bot.

find_count(Item, Counts, Name, C) :- same_word(Item, Name), memberchk([Name, C0], Counts), !, C = C0.

same_word(W, W).
same_word(W, V) :- atom_concat(W, s, V).
same_word(W, V) :- atom_concat(V, s, W), V \== ''.

%% ---- Text for the screen. One high distinction is 80 breasonings.

line(N, Item, C, S) :-
    B is N*C, hd(B, H), format(string(S), "~w ~w = ~D breasonings = ~w", [N, Item, B, H]).

hd(B, "under 0.1 HD") :- B > 0, B < 8, !.
hd(B, S) :-
    T is B*10//80,
    (   T mod 10 =:= 0 -> W is T//10, format(string(S), "~D HD", [W])
    ;   W is T//10, F is T mod 10, format(string(S), "~D.~w HD", [W, F])
    ).

%% ---- Shells: shell 0 is the item, shell 1 is what it needs, and so on.
%% Pairs = [[item,needed],...]. Each item appears once, in its nearest shell.

shells(Item, Pairs, [[Item]|Rest]) :- shells([Item], Pairs, [Item], Rest).

shells(Now, Pairs, Seen, Out) :-
    findall(B, ( member(A, Now), member([A, B], Pairs), \+ memberchk(B, Seen) ), Bs),
    list_to_set(Bs, Next),
    (   Next == [] -> Out = []
    ;   append(Next, Seen, Seen1), Out = [Next|Rest], shells(Next, Pairs, Seen1, Rest)
    ).

%% plan(+N,+Item,+Counts,+Pairs,-Plan): Plan = [[Item,Runs],...] is what is breasoned out for N of
%% an item. Its shells are first, furthest shell first, and the item is last. All are done N times.
%% An item with no count is 1 breasoning, which is one run.

plan(N, Item, Cs, Ps, Plan) :-
    shells(Item, Ps, [_|Shells]), reverse(Shells, Far), append(Far, Needed),
    findall([I, K], ( member(I, Needed), plan_runs(N, I, Cs, K) ), L),
    plan_runs(N, Item, Cs, K0), append(L, [[Item, K0]], Plan).
plan_runs(N, I, Cs, K) :- ( find_count(I, Cs, _, C) -> true ; C = 1 ), runs(N, C, K).

%% ---- Counting dictionary words in text

words(S0, Ws) :-
    string_lower(S0, S), string_codes(S, Cs), letters(Cs, [], Ws).

letters([], Acc, Ws) :- word(Acc, [], Ws).
letters([C|Cs], Acc, Ws) :-
    (   code_type(C, alpha), C =\= 0'_ -> letters(Cs, [C|Acc], Ws)
    ;   word(Acc, Ws1, Ws), letters(Cs, [], Ws1)
    ).
word([], Ws, Ws) :- !.
word(Acc, Ws, [W|Ws]) :- reverse(Acc, Cs), atom_codes(W, Cs).

tally(Ws, Dict, L) :-
    sort(Dict, D), msort(Ws, Sorted), runs(Sorted, Runs),
    findall([W, N], ( member(W-N, Runs), ord_memberchk(W, D) ), L).

runs([], []).
runs([W|Ws], [W-N|Rs]) :- run_of(Ws, W, 1, N, Ws1), runs(Ws1, Rs).
run_of([W|Ws], W, N0, N, Rest) :- !, N1 is N0+1, run_of(Ws, W, N1, N, Rest).
run_of(Ws, _, N, N, Ws).

%% ======== 2. Files

:- dynamic home/1, word_tally/2.
:- prolog_load_context(directory, D), retractall(home(_)), assertz(home(D)).

path(Rel, Path) :- home(H), atomic_list_concat([H, '/', Rel], Path).

read_text(Path, S) :-
    exists_file(Path), !,
    setup_call_cleanup(open(Path, read, In, [encoding(utf8)]), read_string(In, _, S), close(In)).
read_text(_, "").

write_text(Rel, Mode, Goal) :-
    path(Rel, Path), file_directory_name(Path, Dir), make_directory_path(Dir),
    setup_call_cleanup(open(Path, Mode, Out, [encoding(utf8)]), with_output_to_stream(Out, Goal), close(Out)).

with_output_to_stream(Out, Goal) :- with_output_to(string(S), Goal), write(Out, S).

load_rows(Rel, Rows) :- path(Rel, P), read_text(P, S), rows(S, Rows).

save_rows(Rel, Rows) :-
    findall(L, ( member(R, Rows), atomic_list_concat(R, ',', A), format(string(L), "[~w]", [A]) ), Ls),
    atomic_list_concat(Ls, ',\n', Body),
    write_text(Rel, write, format("[~w]~n", [Body])).

counts(Rows)      :- load_rows('big_pedagogy1/counts.txt', Rows).
needs(Rows)       :- load_rows('big_pedagogy1/needs.txt', Rows).
responsible(Rows) :- load_rows('big_pedagogy1/responsible.txt', A), load_rows('big_pedagogy1/private/responsible.txt', B), append(A, B, Rows).

%% The schedule: Good = events, Bad = lines that were not understood.

schedule(Good, Bad) :-
    path('big_pedagogy1/schedule.txt', P), read_text(P, S), split_string(S, "\n", " \t\r", Ls0),
    exclude(skip_line, Ls0, Ls),
    findall(E, ( member(L, Ls), parse_event(L, E) ), Good),
    exclude(parse_event_ok, Ls, Bad).
parse_event_ok(L) :- parse_event(L, _).
skip_line("").
skip_line(L) :- sub_string(L, 0, 1, _, "#").

add_to_schedule(E) :-
    event_text(E, T), path('big_pedagogy1/schedule.txt', P), read_text(P, S),
    ( ( S == "" ; sub_string(S, _, 1, 0, "\n") ) -> Gap = "" ; Gap = "\n" ),
    write_text('big_pedagogy1/schedule.txt', append, format("~w~w~n", [Gap, T])).

write_schedule(Es) :-
    write_text('big_pedagogy1/schedule.txt', write, forall(member(E, Es), ( event_text(E, T), writeln(T) ))).

%% Logs: one Prolog fact per line, in big_pedagogy1/private/.

log_fact(Rel, Fact) :- write_text(Rel, append, format("~k.~n", [Fact])).

log_facts(Rel, Facts) :-
    path(Rel, P),
    (   exists_file(P)
    ->  setup_call_cleanup(open(P, read, In, [encoding(utf8)]), read_facts(In, Facts), close(In))
    ;   Facts = []
    ).
read_facts(In, Fs) :-
    read_term(In, T, []), ( T == end_of_file -> Fs = [] ; Fs = [T|Rest], read_facts(In, Rest) ).

%% saved(Number,date(Y,M,D),Minute,Events): written whenever the schedule has changed.

save_schedule(Date, Min) :-
    schedule(Es, _), log_facts('big_pedagogy1/private/schedules.log', Saved),
    (   last(Saved, saved(_, _, _, Es)) -> true
    ;   length(Saved, N0), N is N0+1, log_fact('big_pedagogy1/private/schedules.log', saved(N, Date, Min, Es))
    ).

%% The tally made by: swipl big_pedagogy1.pl tally

load_tally :-
    retractall(word_tally(_, _)),
    load_rows('big_pedagogy1/tally_books.txt', A), load_rows('big_pedagogy1/private/tally_phil.txt', B),
    forall(( member([W, N], A) ; member([W, N], B) ), assertz(word_tally(W, N))).

tally_of(W, N) :- findall(X, word_tally(W, X), Xs), sum_list(Xs, N).

%% ======== 3. Status, events and prompt

main(Args) :-
    maplist([S]>>(set_stream(S, encoding(utf8))), [user_input, user_output]),
    ( Args = [tally|_] -> tally_main ; status_main(Args) ).

status_main(Args) :-
    load_tally, now(T), when(T, Date, WD, Min), changed(Date, Min),
    (   Args = [day|_]   -> print_day(Date, WD)
    ;   Args = [watch|_] -> status(Date, WD, Min), start_others(watch), start_clock(T)
    ;   status(Date, WD, Min), help, start_others(prompt),
        thread_create(start_clock(T), _, [detached(true)]),
        message_queue_create(_, [alias(typed_events)]), thread_create(typed_worker, Worker),
        prompt_loop, finish_typed(Worker)
    ).

%% ---- Clock: T counts minutes. Minutes missed while asleep are caught up.

now(T) :- get_time(S), T is floor(S/60).
when(T, date(Y, M, D), WD, Min) :-
    S is T*60, stamp_date_time(S, date(Y, M, D, H, Mi, _, _, _, _), local),
    day_of_the_week(date(Y, M, D), WD), Min is H*60+Mi.

%% a thread that is stopped by quitting is not an error
report('$aborted') :- !.
report(unwind(_)) :- !.
report(E) :- print_message(error, E).

start_clock(T) :- catch(daily(T), E, report(E)), clock(T).

clock(T0) :-
    get_time(S), Wait is 60.05 - (S - 60*floor(S/60)), sleep(Wait), now(T1),
    From is max(T0+1, T1-1440),
    forall(between(From, T1, T), catch(minute(T), E, report(E))),
    T2 is max(T0, T1), clock(T2).

minute(T) :-
    with_mutex(files, hour_status(T, Date, Due)),
    forall(member(Min-ev(_, _, _, N, Item, _), Due),
           ( show_time(Min, S), format("~N~w: ", [S]), do_event(N, Item, Date, Min) )),
    ( T mod 60 =:= 0 -> daily(T) ; true ),
    flush_output.

hour_status(T, Date, Due) :-
    when(T, Date, WD, Min), changed(Date, Min),
    ( Min mod 60 =:= 0 -> nl, status(Date, WD, Min) ; true ),
    schedule(Es, _),
    findall(Min-E, ( member(E, Es), event_today(E, Date, WD), due_minutes(E, WD, L), memberchk(Min, L) ), Due).

%% ---- Breasoning out: every run is a separate bc12 from bc12.pl, and is logged when it has finished.

do_event(N, Item, Date, Min) :-
    (   item_count(Item, Name, C)
    ->  print_event(N, Name, C), breason_event(N, Name, event, Date, Min)
    ;   no_count(Item)
    ).

%% the shells, then the item. It always succeeds, so that later events still run if one fails.
breason_event(N, Name, Kind, Date, Min) :-
    with_mutex(files, item_plan(N, Name, Plan)), append(Needed, [[_, K]], Plan),
    (   breason_shells(Needed, Name, Date, Min), breason_out(1, K, Name, Kind, Date, Min) -> true
    ;   true
    ).

item_plan(N, Name, Plan) :-
    needs(Ps), shells(Name, Ps, Shells), append(Shells, Items),
    findall([I, C], ( member(I, Items), item_count(I, _, C) ), Cs), plan(N, Name, Cs, Ps, Plan).

breason_shells([], _, _, _).
breason_shells([[I, K]|Needed], Name, Date, Min) :-
    breason_out(1, K, I, needed_by(Name), Date, Min), breason_shells(Needed, Name, Date, Min).

%% breason_out(+I,+K,+Name,+Kind,+Date,+Min): runs I to K. It stops at a run that fails.

breason_out(I, K, _, _, _, _) :- I > K, !.
breason_out(I, K, Name, Kind, Date, Min) :-
    breason_one(I, K, Name, Kind, Date, Min), I1 is I+1, breason_out(I1, K, Name, Kind, Date, Min).

breason_one(I, K, Name, Kind, Date, Min) :-
    flush_output, bc12, bc12_breasonings(B), hd(B, H),
    ( Kind = needed_by(For) -> format(string(Why), " (needed by ~w)", [For]) ; Why = "" ),
    format("~N  ~w ~w of ~w: ~D breasonings = ~w breasoned out~w~n", [Name, I, K, B, H, Why]), flush_output,
    with_mutex(files, log_fact('big_pedagogy1/private/breasoned.log', breasoned(Date, Min, Name, Kind, B))).

%% The items in responsible.txt (that are not in today's schedule) are breasoned out once a day,
%% as soon as the program is running. Any that were done earlier today are not done again.

daily(T) :-
    when(T, Date, WD, Min),
    with_mutex(files, findall(d(Name, I, K, R), daily_left(Date, WD, Name, I, K, R), Ds)),
    ( Ds == [] -> true ; format("~NBreasoning out today's daily items~n") ),
    ( forall(member(d(Name, I, K, R), Ds), daily_item(Name, I, K, R, Date, Min)) -> true ; true ),
    flush_output.

%% the shells are breasoned out before each one of the item (each is Runs runs)
daily_item(_, I, K, _, _, _) :- I > K, !.
daily_item(Name, I, K, Runs, Date, Min) :-
    (   (I-1) mod Runs =:= 0
    ->  with_mutex(files, item_plan(1, Name, Plan)), append(Needed, [_], Plan), breason_shells(Needed, Name, Date, Min)
    ;   true
    ),
    breason_one(I, K, Name, daily, Date, Min), I1 is I+1, daily_item(Name, I1, K, Runs, Date, Min).

daily_left(Date, WD, Name, I, K, R) :-
    schedule(Es, _), usual(Es, Date, WD, Usual),
    log_facts('big_pedagogy1/private/breasoned.log', Fs),
    member(ev(_, _, _, N, Name, _), Usual), item_count(Name, _, C), runs(N, C, K), runs(1, C, R),
    findall(x, member(breasoned(Date, _, Name, daily, _), Fs), Done), length(Done, D),
    D < K, I is D+1.

bc12 :-
    bc12_path(P),
    (   \+ exists_file(P)
    ->  format("  Not breasoned out: ~w not found (see big_pedagogy1/folders.txt)~n", [P]), fail
    ;   with_mutex(bc12, bc12_exit(P, Exit)),
        ( Exit == 0 -> true ; format("  Not breasoned out: bc12.pl stopped with code ~w~n", [Exit]), fail )
    ).

bc12_path(P) :-
    load_rows('big_pedagogy1/folders.txt', Fs),
    ( folder(bc12, Fs, P) -> true ; folder(bc12, [[bc12, '../Time_Machine/bc12.pl']], P) ).

%% bc12.pl is run in its own Prolog, so a problem in it cannot stop this program.
bc12_exit(P, Exit) :-
    current_prolog_flag(executable, Swipl),
    process_create(Swipl, ['-g', 'bc12, halt(0)', '-t', 'halt(1)', P],
                   [stdin(null), stdout(null), stderr(null), process(Id)]),
    process_wait(Id, exit(Exit)), !.
bc12_exit(_, killed).

breasoned_today(Date, B) :-
    log_facts('big_pedagogy1/private/breasoned.log', Fs),
    findall(X, member(breasoned(Date, _, _, _, X), Fs), Xs), sum_list(Xs, B).

%% ---- Each second: 16,000 breasonings for other breasonings, with the bc12 predicate of the
%% JavaScript app (64 times 250 objects). bc12.pl takes longer than a second.

:- dynamic others_now/3, others_list/2.

start_others(Mode) :- thread_create(catch(others_main(Mode), E, report(E)), _, [detached(true)]).

others_main(Mode) :-
    js_bc12_path(P),
    (   exists_file(P), load_files(js_app:P, [silent(true)]), catch(js_app:bc12, _, fail)
    ->  at_halt(save_others), bc12_breasonings(B),
        format("~NBreasoning out ~D breasonings each second for other breasonings~n", [B]), flush_output,
        get_time(S), Next is floor(S)+1, each_second(Next, 0, Mode)
    ;   format("~NNot breasoning out for other breasonings: cannot use ~w (see big_pedagogy1/folders.txt)~n", [P]), flush_output
    ).

js_bc12_path(P) :-
    load_rows('big_pedagogy1/folders.txt', Fs),
    (   folder(js_bc12, Fs, P) -> true
    ;   folder(js_bc12, [[js_bc12, '../Time_Machine/web/prolog/big_medit2-web.pl']], P)
    ).

%% Second is the clock second to start at, I counts the seconds.
%% Seconds missed while the computer sleeps are left out.
each_second(Second, I, Mode) :-
    get_time(S0), Wait is max(0, Second-S0), sleep(Wait), T is Second//60, when(T, Date, WD, Min),
    new_minute(Date, WD, Min, Mode), others_list(_, Items), turn(I, Items, Item),
    js_app:bc12, bc12_breasonings(B),
    retract(others_now(Date, Min, D0)), D is D0+B, assertz(others_now(Date, Min, D)),
    notify(B, Item), !,
    get_time(S1), Next is max(Second+1, floor(S1)), I1 is I+1, each_second(Next, I1, Mode).

%% the notification is in the title of the terminal window, so that it does not break up typing
notify(Done, Item) :-
    (   stream_property(user_output, tty(true))
    ->  format("\e]0;Breasoning out ~D for other breasonings: ~w\a", [Done, Item]), flush_output
    ;   true
    ).

new_minute(Date, _, Min, _) :- others_now(Date, Min, _), !.
new_minute(Date, WD, Min, Mode) :-
    (   others_now(_, M0, D), Mode == watch
    ->  show_time(M0, S), others_list(_, L0), atomic_list_concat(L0, ', ', A), hd(D, H),
        format("~N~w: ~D breasonings = ~w breasoned out for other breasonings: ~w~n", [S, D, H, A]), flush_output
    ;   true
    ),
    save_others, assertz(others_now(Date, Min, 0)),
    with_mutex(files, ( counts(Cs), day_needs(Date, WD, Needs) )),
    findall(X, ( member([X, _], Cs), \+ memberchk(X, [breasoning, 'high distinction']) ), Items),
    findall(X, ( member(need(X0, _), Needs), ( X = X0 ; relation_of(X0, X) ) ), Today),
    others(Items, Today, L), retractall(others_list(_, _)), assertz(others_list(Date, L)).

relation_of(Name, Rel) :- responsible(Rs), member([Name, _, Rel, _], Rs).

%% one line a minute, in a file for each day
save_others :-
    forall(retract(others_now(Date, Min, B)),
           ( B =:= 0 -> true ; others_log(Date, F), log_fact(F, others(Date, Min, B)) )).
others_log(date(Y, M, D), F) :- format(atom(F), "big_pedagogy1/private/others-~w-~w-~w.log", [Y, M, D]).

others_today(Date, B) :-
    others_log(Date, F), log_facts(F, Fs), findall(X, member(others(_, _, X), Fs), Xs),
    findall(X, others_now(Date, _, X), Ys), append(Xs, Ys, Zs), sum_list(Zs, B).

changed(Date, Min) :- save_schedule(Date, Min).

%% ---- What is needed on a day: need(Name,Hours)

item_count(Item, Name, C) :- counts(Cs), find_count(Item, Cs, Name, C), !.
item_count(Item, Item, C) :- responsible(Rs), member([Item, _, Rel, _], Rs), counts(Cs), find_count(Rel, Cs, _, C), !.
item_count(Item, Item, 1) :- word_tally(Item, _), !.   % any other dictionary word is 1 breasoning

day_needs(Date, WD, Needs) :-
    schedule(Es, _), log_facts('big_pedagogy1/private/entries.log', Ens),
    findall(E, ( member(E, Es), event_today(E, Date, WD) ), Planned),
    usual(Es, Date, WD, Usual),
    findall(ev(Date, M, none, N, I, once), member(entry(Date, M, N, I), Ens), Typed),
    append([Usual, Planned, Typed], All),
    findall(Name-Hs, ( member(E, All), E = ev(_, _, _, _, I, _),
                       item_count(I, Name, C), event_hours(E, C, WD, Hs) ), Ps),
    findall(Name, member(Name-_, Ps), Ns0), list_to_set(Ns0, Ns),
    findall(need(Name, Sum), ( member(Name, Ns), findall(H, member(Name-H, Ps), Hss),
                               foldl(maplist([A,B,X]>>(X is A+B)), Hss, [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0], Sum) ), Needs).

%% usual(+Schedule,+Date,+Weekday,-Events): the daily items that are not in today's schedule

usual(Es, Date, WD, Usual) :-
    findall(Name, ( member(E, Es), event_today(E, Date, WD), E = ev(_, _, _, _, I, _), item_count(I, Name, _) ), Names),
    responsible(Rs),
    findall(ev(every, none, none, N, I, day),
            ( member([I, _, _, N], Rs), N > 0, \+ memberchk(I, Names) ), Usual).

%% ---- Printing

status(date(Y, M, D), WD, Min) :-
    Date = date(Y, M, D), H is Min//60, Top is H*60, show_time(Top, HS), day_words(weekday(WD), [DN]),
    day_needs(Date, WD, Needs), responsible(Rs),
    format("~n~w ~w ~w/~w/~w: breasonings needed~n", [HS, DN, D, M, Y]),
    format("~w~t~30||~t~w~12+~t~w~12+~t~w~12+~t~w~16+~n", ["", "this hour", "today", "today", "in books, phil"]),
    findall(Cat, member([_, Cat, _, _], Rs), Cs0), append(Cs0, [other], Cs1), list_to_set(Cs1, Cats),
    forall(member(Cat, Cats), print_category(Cat, H, Needs, Rs)),
    findall(X-S, ( member(need(_, L), Needs), nth0(H, L, X), sum_list(L, S) ), Ps),
    pairs_keys_values(Ps, Xs, Ss), sum_list(Xs, HT), sum_list(Ss, DT), hd(DT, HD),
    format("~w~t~30||~t~D~12+~t~D~12+~t~w~12+~n", ["total", HT, DT, HD]),
    breasoned_today(Date, BB), hd(BB, BH), format("breasoned out today with bc12.pl: ~D = ~w~n", [BB, BH]),
    others_today(Date, OB), hd(OB, OH), format("breasoned out today for other breasonings: ~D = ~w~n", [OB, OH]),
    schedule(_, Bad), forall(member(L, Bad), format("Not understood in schedule.txt: ~w~n", [L])),
    schedule(Es, _), forall(( member(ev(_, _, _, _, I, _), Es), \+ item_count(I, _, _) ), no_count(I)),
    findall([N, X], ( member(need(N, L), Needs), nth0(H, L, X) ), Row),
    log_status(status(Date, HS, Row)).

%% each hour is logged once
log_status(status(Date, HS, Row)) :-
    ( logged(Date, HS) -> true ; assertz(logged(Date, HS)), log_fact('big_pedagogy1/private/status.log', status(Date, HS, Row)) ).
:- dynamic logged/2.

print_category(Cat, H, Needs, Rs) :-
    findall(row(Name, Rel, L), ( member(need(Name, L), Needs), category(Name, Rs, Cat, Rel) ), Rows),
    (   Rows == [] -> true
    ;   format("~w~n", [Cat]),
        forall(member(row(Name, Rel, L), Rows),
               ( nth0(H, L, X), sum_list(L, S), hd(S, HD), books(Name, B),
                 ( memberchk(Rel, [me, '']) -> Label = Name ; format(atom(Label), "~w (my ~w)", [Name, Rel]) ),
                 format("  ~w~t~30||~t~D~12+~t~D~12+~t~w~12+~t~w~16+~n", [Label, X, S, HD, B]) ))
    ).

category(Name, Rs, Cat, Rel) :- ( member([Name, C, R, _], Rs) -> Cat = C, Rel = R ; Cat = other, Rel = '' ).

books(W, S) :- tally_of(W, N), ( N > 0 -> hd(N, S) ; S = "-" ).

print_event(N, Name, C) :- line(N, Name, C, S), writeln(S), print_shells(N, Name).

no_count(Item) :- format("No count for ~w. To add one: count ~w 16000~n", [Item, Item]).

print_shells(N, Item) :-
    needs(Ps), shells(Item, Ps, [_|Shells]),
    forall(nth1(K, Shells, L),
           ( findall(A, ( member(I, L), needed_count(N, I, B), format(atom(A), "~w ~w ~D", [N, I, B]) ), As),
             atomic_list_concat(As, ', ', S), format("  shell ~w: ~w~n", [K, S]) )),
    (   Shells == [] -> true
    ;   findall(B, ( member(L, [[Item]|Shells]), member(I, L), needed_count(N, I, B) ), Bs),
        sum_list(Bs, T), hd(T, HD), format("  with all shells: ~D breasonings = ~w~n", [T, HD])
    ).
needed_count(N, I, B) :- ( item_count(I, _, C) -> true ; C = 1 ), B is N*C.

print_day(Date, WD) :-
    day_needs(Date, WD, Needs),
    forall(between(0, 23, H),
           ( T is H*60, show_time(T, HS),
             findall(X-A, ( member(need(N, L), Needs), nth0(H, L, X), X > 0, format(atom(A), "~w ~D", [N, X]) ), Ps),
             sort(1, @>=, Ps, Sorted), pairs_values(Sorted, As), atomic_list_concat(As, ', ', S),
             format("~w~t~8|~w~n", [HS, S]) )).

%% ---- Prompt

help :-
    writeln("\nType any of these:"),
    writeln("  meditation                 breason out 1 now, and what it needs"),
    writeln("  2 meditation               breason out 2 now, and what they need"),
    writeln("  2 meditation, 3 sales      several events at once"),
    writeln("  sales pedagogy             1 of each now"),
    writeln("  1 PM 2 meditation          add it to the schedule (every day)"),
    writeln("  Monday 1 PM 1 essay        add it for one day of the week (or 28/12/26)"),
    writeln("  3 sales per day            a rate: per hour, per day or per week"),
    writeln("  count meditation 16000     change a count"),
    writeln("  time travel needs music    add a dependency (the next shell)"),
    writeln("  remove 2                   remove line 2 of the schedule"),
    writeln("  status, day, schedule, saved, use 1, help, quit"),
    writeln("Typed events are breasoned out in the background. quit waits for them.").

prompt_loop :-
    format("~N> "), flush_output, read_line_to_string(user_input, L),
    (   L == end_of_file -> true
    ;   tokens(L, Ts), memberchk(Ts, [["quit"], ["exit"]]) -> true
    ;   split_string(L, ",", "", Parts),               % several events: 2 meditation, 3 sales
        forall(( member(P, Parts), tokens(P, Ts1), Ts1 \== [] ),
               ( catch(typed(Ts1), E, report(E)) -> true ; writeln("Not understood. Type help.") )),
        prompt_loop
    ;   prompt_loop
    ), !.

typed(Ts) :-
    retractall(entered(_, _, _, _)), with_mutex(files, command(Ts)),
    forall(retract(entered(N, Name, Date, Min)),
           ( item_count(Name, _, C), print_event(N, Name, C), print_tally(Name),
             thread_send_message(typed_events, event(N, Name, Date, Min)) )).
:- dynamic entered/4.

enter(N, Name, Date, Min) :-
    log_fact('big_pedagogy1/private/entries.log', entry(Date, Min, N, Name)), assertz(entered(N, Name, Date, Min)).

%% typed events wait in a queue, so that you can go on typing
typed_worker :-
    thread_get_message(typed_events, M),
    (   M = event(N, Name, Date, Min)
    ->  catch(breason_event(N, Name, event, Date, Min), E, report(E)), typed_worker
    ;   true
    ).
finish_typed(Worker) :-
    thread_send_message(typed_events, quit),
    message_queue_property(typed_events, size(N)),
    ( N > 1 -> writeln("Finishing the events that you typed. Ctrl-C stops them.") ; true ),
    flush_output, thread_join(Worker, _).

command(Ts) :- now(T), when(T, Date, WD, Min), command(Ts, Date, WD, Min), !, changed(Date, Min).

command(["help"], _, _, _) :- help.
command(["status"], Date, WD, Min) :- status(Date, WD, Min).
command(["day"], Date, WD, _) :- print_day(Date, WD).
command(["schedule"], _, _, _) :- schedule(Es, _), print_events(Es).
command(["saved"], _, _, _) :-
    log_facts('big_pedagogy1/private/schedules.log', Ss),
    forall(member(saved(N, date(Y, M, D), Min, Es), Ss),
           ( show_time(Min, S), format("~w. ~w/~w/~w ~w~n", [N, D, M, Y, S]),
             forall(member(E, Es), ( event_text(E, T), format("     ~w~n", [T]) )) )).
command(["use", NS], _, _, _) :-
    whole(NS, N), log_facts('big_pedagogy1/private/schedules.log', Ss),
    ( member(saved(N, _, _, Es), Ss) -> write_schedule(Es), print_events(Es) ; writeln("No saved schedule has that number.") ).
command(["remove", NS], _, _, _) :-
    whole(NS, N), schedule(Es, _),
    ( nth1(N, Es, _, Rest) -> write_schedule(Rest), print_events(Rest) ; writeln("No schedule line has that number.") ).
command(["count"|Ts], _, _, _) :-
    append(Ws, [NS], Ts), Ws \== [], product(NS, C), integer(C), item_words(Ws, W), counts(Cs),
    ( find_count(W, Cs, Name, _) -> true ; Name = W ),
    (   append(A, [[Name, _]|B], Cs) -> append(A, [[Name, C]|B], Cs1) ; append(Cs, [[Name, C]], Cs1) ),
    save_rows('big_pedagogy1/counts.txt', Cs1), line(1, Name, C, S), writeln(S).
command(Ts, _, _, _) :-
    append(As, ["needs"|Bs], Ts), As \== [], Bs \== [], !, item_words(As, A), item_words(Bs, B), needs(Ps),
    ( memberchk([A, B], Ps) -> true ; append(Ps, [[A, B]], Ps1), save_rows('big_pedagogy1/needs.txt', Ps1) ),
    print_item(A).
command(Ts, Date, _, Min) :-
    atomic_list_concat(Ts, ' ', A), parse_event(A, E), !, E = ev(Day, From, _, N, Item, Per),
    (   \+ item_count(Item, _, _) -> no_count(Item)
    ;   Day == every, From == none, Per == once
    ->  item_count(Item, Name, _), enter(N, Name, Date, Min)
    ;   add_to_schedule(E), event_text(E, S), format("Added to the schedule: ~w~n", [S]),
        item_count(Item, Name, C), print_event(N, Name, C)
    ).
command(Ts, Date, _, Min) :-                     % words without a number are events too
    item_words(Ts, W),
    (   item_count(W, Name, _) -> enter(1, Name, Date, Min)
    ;   member(T, Ts), string_code(1, T, C), between(0'0, 0'9, C) -> writeln("Not understood. Type help.")
    ;   forall(member(T, Ts), ( atom_string(A, T), ( item_count(A, Name, _) -> enter(1, Name, Date, Min) ; no_count(A) ) ))
    ).

item_words(Ts, W) :- atomic_list_concat(Ts, ' ', W).

print_events(Es) :- forall(nth1(N, Es, E), ( event_text(E, S), format("~w. ~w~n", [N, S]) )).

print_item(I) :-
    ( item_count(I, _, C) -> true ; C = 1 ), line(1, I, C, S), writeln(S), print_shells(1, I), print_tally(I).

print_tally(I) :- tally_of(I, N), ( N > 0 -> hd(N, HD), format("  in books and phil: ~D times = ~w~n", [N, HD]) ; true ).

%% ======== 4. Tally: how often each brdict1.txt word is in the Lucian Academy books and in
%% phil files newer than the latest book

tally_main :-
    utf8_locale,
    load_rows('big_pedagogy1/folders.txt', Fs),
    folder(books, Fs, LA), folder(phil, Fs, Phil),
    path('brdict1.txt', DictPath),
    ( exists_file(DictPath) -> true ; format("Not found: ~w (see big_pedagogy1/folders.txt)~n", [DictPath]), halt(1) ),
    read_text(DictPath, S), rows(S, Rows),
    findall(W, ( member([W, _], Rows), atom(W), W \== '' ), Dict),
    atom_concat(LA, '/Books', B1), atom_concat(LA, '/Books1', B2),
    text_files(B1, 0, F1), text_files(B2, 0, F2), append(F1, F2, Books),
    tally_files(Books, Dict, BT), save_rows('big_pedagogy1/tally_books.txt', BT), report(books, Books, BT),
    (   exists_directory(Phil)
    ->  latest_book(LA, Books, Latest), format_time(string(D), "%d/%m/%Y %H:%M", Latest),
        format("latest book: ~w~n", [D]),
        text_files(Phil, Latest, New), tally_files(New, Dict, PT),
        save_rows('big_pedagogy1/private/tally_phil.txt', PT), report('newer phil files', New, PT)
    ;   format("Not found: ~w (phil was not counted again)~n", [Phil])
    ).

%% so that accented letters count as letters whatever the terminal's language is
utf8_locale :-
    ( member(L, ['C.UTF-8', 'en_US.UTF-8', 'en_AU.UTF-8']), catch(setlocale(ctype, _, L), _, fail) -> true ; true ).

%% big_pedagogy1/folders.txt: a path may start with ~ or be relative to this repo
folder(K, Fs, P) :-
    member([K, P0], Fs), expand_file_name(P0, [P1]), home(H), absolute_file_name(P1, P, [relative_to(H)]).

%% the last commit that changed a book, or the newest book file if git cannot say
latest_book(LA, Books, T) :-
    (   catch(git_time(LA, T), _, fail) -> true
    ;   findall(X, ( member(F, Books), time_file(F, X) ), Xs), max_list([0|Xs], T)
    ).
git_time(LA, T) :-
    process_create(path(git), ['-C', LA, log, '-1', '--format=%ct', '--', 'Books', 'Books1'],
                   [stdout(pipe(O)), stderr(null)]),
    read_string(O, _, S0), close(O), split_string(S0, "", " \n", [S]), number_string(T, S).

%% .txt files (and .pl and unnamed types in phil) changed after a time; breasoningstatus is skipped
text_files(Dir, After, Fs) :-
    (   exists_directory(Dir) -> directory_files(Dir, Es) ; Es = [] ),
    findall(F, ( member(E, Es), \+ sub_atom(E, 0, _, _, '.'), atomic_list_concat([Dir, '/', E], P),
                 (   exists_directory(P) -> \+ E == breasoningstatus, text_files(P, After, Sub), member(F, Sub)
                 ;   exists_file(P), file_name_extension(_, X, P), text_type(X, After),
                     time_file(P, T), T > After, F = P ) ), Fs).
text_type(txt, _).
text_type(X, After) :- After > 0, memberchk(X, [pl, md, '']).

tally_files(Files, Dict, T) :-
    findall(W, ( member(F, Files), catch(read_text(F, S), _, S = ""), words(S, Ws), member(W, Ws) ), All),
    tally(All, Dict, T).

report(Name, Files, T) :-
    length(Files, NF), length(T, NW), findall(N, member([_, N], T), Ns), sum_list(Ns, B), hd(B, HD),
    format("~w: ~D files, ~D dictionary words, ~D breasonings = ~w~n", [Name, NF, NW, B, HD]).
