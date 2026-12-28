# Proof

Part 1 of `big_pedagogy1.pl` holds every calculation and has no files, clock or printing. The claims below are about part 1. Parts 2 to 4 read, print, save and run the JavaScript app's `bc12`; they were tested by running them and are not proved.

## 1. No breasoning is lost when a total is shared over hours

`share(T,N,I,S)` gives slot I (0 to N-1) the amount S = floor(T(I+1)/N) - floor(TI/N).

* **Adds up.** The sum over I telescopes: every middle term cancels, leaving floor(TN/N) - floor(0) = T.
* **Even.** For any x, floor(x + T/N) - floor(x) is floor(T/N) or ceil(T/N). So two slots differ by at most 1, and no slot is negative when T >= 0.

An event with no rate, or `per day`, shares N\*Count over its window of Len hours. The map H -> (H-Start) mod 24 is one-to-one on 0..23, and exactly Len hours land in 0..Len-1, so the 24 hours add up to N\*Count. With `per hour`, each of the Len hours has N\*Count. With `per week`, hour H of weekday D is slot 24(D-1)+H, which takes each value 0..167 once in a week, so the week adds up to N\*Count.

Checked: lemmas `shares_add_up`, `shares_are_even`, `hours_are_24`, `hours_add_up`; exhaustive `all_shares_add_up` (T 0..300, N 1..168) and `week_adds_up`.

## 2. Times are read back as they were written

`show_time` writes hour H as (H mod 12, or 12) with AM below 12 and PM otherwise. `clock12` takes the hour mod 12 and adds 12 for PM, which undoes it. Checked for all 1,440 minutes of a day.

## 3. A schedule line means one thing

`parse_event` commits to its first sensible reading, so it gives at most one event. `event_text` writes an event as a line that parses to the same event, so a saved schedule that is brought back is the same schedule. Checked on the event pairs: `event_round_trip`, `parse_round_trip`.

## 4. Shells

* **Ends.** Each step adds at least one item not seen before, or stops. Items come from a finite list, so it stops, even when items need each other in a circle.
* **No repeats.** An item is taken only if it is not in Seen, and each shell is made a set and then added to Seen.
* **Nearest shell.** By induction on k: shell k holds exactly the items whose shortest chain of needs from the item has length k. For k = 0 this is the item. An item at distance k+1 is needed by one at distance k and is not in Seen, so it is taken at step k+1, and nothing else is.
* **Complete.** It stops only when everything needed by the last shell has been seen.

Checked: `shells_no_repeats`, `shells_are_needed`, `shells_complete`.

### What is breasoned out for an event

`plan` takes the shells of the item, puts the furthest shell first and the item last, and gives each of them N times the runs for its count. So nothing is breasoned out before what it needs, unless items need each other in a circle; nothing in the shells is left out or listed twice; and everything is done in multiples of N. Checked: `plan_ends_with_item`, `plan_is_the_shells`, `plan_furthest_first`, `plan_in_multiples` and the plan pairs.

## 5. When and how many times bc12 is run

`due_minutes` gives the minutes of the day at which an event is run. With `per hour` it gives one minute in each hour of the window: the start time, then the top of each of the other Len-1 hours, which are different hours because (Start+I) mod 24 is one-to-one for I < Len <= 24. With `per week` it gives 12 AM on Monday only. Otherwise it gives one minute. So no event is run twice for the same hour. Checked: `due_once_a_slot` and the due pairs.

One `bc12` is 16,000 breasonings. `runs` gives each of the N its own ceil(Count/16000) runs. That is the least whole number of runs R with 16000R >= Count, so the runs are enough and none is spare. With a count of 16,000 it is exactly one run each. Checked: `runs_are_enough`, `no_run_too_many` and the runs pairs.

### Each second for other breasonings

`others` keeps only items that are not needed today (or keeps them all if that would leave none), and `turn` gives second I to item I mod N, so N items each get one second in every N. Checked: `others_are_other`, `turn_is_an_item` and their pairs.

## 6. Tally

The words are sorted, so equal words are next to each other, and `run_of` counts each group once. Only words in the dictionary are kept. Checked: `tally_in_dictionary` and the tally pairs.

## The pairs

The 200 pairs in `io.pl` came from a separate reference program in another language, so a mistake would have to be made in both to go unnoticed. Each must give exactly one answer.
