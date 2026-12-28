% 200 input/output pairs for big_pedagogy1, generated from an independent
% reference specification (not from this Prolog code).

io(time("1 PM"), 780).
io(time("12 AM"), 0).
io(time("12 PM"), 720).
io(time("1pm"), 780).
io(time("1:30 PM"), 810).
io(time("13:05"), 785).
io(time("0:00"), 0).
io(time("11:59 PM"), 1439).
io(time("11:03 am"), 663).
io(time("1:28 PM"), 808).
io(time("1:38 am"), 98).
io(time("6:17 pm"), 1097).
io(time("12:28 PM"), 748).
io(time("1:58 AM"), 118).
io(time("7:19 am"), 439).
io(time("2:56 AM"), 176).
io(time("2:16 pm"), 856).
io(time("8:12 am"), 492).
io(time("6:48 PM"), 1128).
io(time("2:01 AM"), 121).
io(show_time(253), "4:13 AM").
io(show_time(457), "7:37 AM").
io(show_time(1291), "9:31 PM").
io(show_time(1284), "9:24 PM").
io(show_time(1193), "7:53 PM").
io(show_time(126), "2:06 AM").
io(show_time(1181), "7:41 PM").
io(show_time(1199), "7:59 PM").
io(show_time(812), "1:32 PM").
io(show_time(101), "1:41 AM").
io(show_time(452), "7:32 AM").
io(show_time(95), "1:35 AM").
io(show_time(1140), "7 PM").
io(show_time(272), "4:32 AM").
io(show_time(593), "9:53 AM").
io(show_time(858), "2:18 PM").
io(show_time(295), "4:55 AM").
io(show_time(1107), "6:27 PM").
io(show_time(241), "4:01 AM").
io(show_time(1169), "7:29 PM").
io(parse("meditation"), not_understood).
io(parse(""), not_understood).
io(parse("0 meditation"), not_understood).
io(parse("2"), not_understood).
io(parse("1 PM"), not_understood).
io(parse("13 PM 1 sales"), not_understood).
io(parse("30/2/2027 1 sales"), not_understood).
io(parse("1 PM 1 sales per week"), not_understood).
io(parse("9 AM to 9 AM 1 sales"), not_understood).
io(parse("3 sales per month"), not_understood).
io(parse("3 am 4 time travel per hour"), ev(every,180,none,4,'time travel',hour)).
io(parse("2 essay per week"), ev(every,none,none,2,essay,week)).
io(parse("4 medicine per week"), ev(every,none,none,4,medicine,week)).
io(parse("7 BREASONING PER WEEK"), ev(every,none,none,7,breasoning,week)).
io(parse("9:30 AM to 5:30 AM 4 meditation per day"), ev(every,570,330,4,meditation,day)).
io(parse("8 time travel per hour"), ev(every,none,none,8,'time travel',hour)).
io(parse("Thursday 10:30 AM to 3:30 PM 7 meditation"), ev(weekday(4),630,930,7,meditation,once)).
io(parse("10 AM TO 11 AM 8 ESSAY"), ev(every,600,660,8,essay,once)).
io(parse("8 body replacement"), ev(every,none,none,8,'body replacement',once)).
io(parse("Saturday 6 PM 8 time travel"), ev(weekday(6),1080,none,8,'time travel',once)).
io(parse("2:30 pm to 7:30 pm 2 medicine per day"), ev(every,870,1170,2,medicine,day)).
io(parse("7:30 AM TO 3:30 PM 2 SALES"), ev(every,450,930,2,sales,once)).
io(parse("7 breasoning per day"), ev(every,none,none,7,breasoning,day)).
io(parse("7 sales per hour"), ev(every,none,none,7,sales,hour)).
io(parse("TUESDAY 12 AM TO 6:30 PM 3 TIME TRAVEL"), ev(weekday(2),0,1110,3,'time travel',once)).
io(parse("Friday 6 PM to 4 AM 9 essay"), ev(weekday(5),1080,240,9,essay,once)).
io(parse("9 MEDICINE"), ev(every,none,none,9,medicine,once)).
io(parse("13/11/2029 2 am 8 sales per day"), ev(date(2029,11,13),120,none,8,sales,day)).
io(parse("6 pm to 3 am 6 essay per hour"), ev(every,1080,180,6,essay,hour)).
io(parse("4:30 AM 6 ESSAY"), ev(every,270,none,6,essay,once)).
io(text(ev(weekday(7),870,570,2,sales,day)), "Sunday 2:30 PM to 9:30 AM 2 sales per day").
io(text(ev(every,none,none,8,breasoning,once)), "8 breasoning").
io(text(ev(every,990,1320,9,meditation,once)), "4:30 PM to 10 PM 9 meditation").
io(text(ev(every,none,none,5,'body replacement',week)), "5 body replacement per week").
io(text(ev(every,690,none,6,breasoning,once)), "11:30 AM 6 breasoning").
io(text(ev(every,none,none,6,'body replacement',once)), "6 body replacement").
io(text(ev(every,none,none,4,breasoning,once)), "4 breasoning").
io(text(ev(every,none,none,4,sales,once)), "4 sales").
io(text(ev(every,none,none,8,'time travel',week)), "8 time travel per week").
io(text(ev(every,none,none,8,'time travel',once)), "8 time travel").
io(text(ev(every,420,900,4,'time travel',hour)), "7 AM to 3 PM 4 time travel per hour").
io(text(ev(every,none,none,1,medicine,once)), "1 medicine").
io(text(ev(every,1260,720,4,medicine,hour)), "9 PM to 12 PM 4 medicine per hour").
io(text(ev(date(2028,2,26),none,none,7,medicine,once)), "26/2/2028 7 medicine").
io(text(ev(every,300,240,1,sales,day)), "5 AM to 4 AM 1 sales per day").
io(text(ev(every,none,none,8,breasoning,week)), "8 breasoning per week").
io(text(ev(every,900,none,6,sales,once)), "3 PM 6 sales").
io(text(ev(every,none,none,9,sales,week)), "9 sales per week").
io(text(ev(weekday(6),990,none,3,medicine,once)), "Saturday 4:30 PM 3 medicine").
io(text(ev(every,480,960,4,breasoning,once)), "8 AM to 4 PM 4 breasoning").
io(share(300,11), [27,27,27,28,27,27,27,28,27,27,28]).
io(share(132,18), [7,7,8,7,7,8,7,7,8,7,7,8,7,7,8,7,7,8]).
io(share(214,5), [42,43,43,43,43]).
io(share(31,24), [1,1,1,2,1,1,2,1,1,1,2,1,1,2,1,1,1,2,1,1,2,1,1,2]).
io(share(181,15), [12,12,12,12,12,12,12,12,12,12,12,12,12,12,13]).
io(share(339,19), [17,18,18,18,18,18,17,18,18,18,18,18,17,18,18,18,18,18,18]).
io(share(264,14), [18,19,19,19,19,19,19,18,19,19,19,19,19,19]).
io(share(256,5), [51,51,51,51,52]).
io(share(272,5), [54,54,55,54,55]).
io(share(268,17), [15,16,16,16,15,16,16,16,15,16,16,16,15,16,16,16,16]).
io(hours(ev(every,none,none,1,breasoning,once),80,2), [3,3,4,3,3,4,3,3,4,3,3,4,3,3,4,3,3,4,3,3,4,3,3,4]).
io(hours(ev(every,none,none,9,meditation,once),250,6), [93,94,94,94,93,94,94,94,93,94,94,94,93,94,94,94,93,94,94,94,93,94,94,94]).
io(hours(ev(every,none,none,9,essay,week),4000,7), [214,214,215,214,214,214,215,214,214,215,214,214,214,215,214,214,215,214,214,214,215,214,214,215]).
io(hours(ev(every,360,180,9,medicine,once),16000,1), [6857,6857,6858,0,0,0,6857,6857,6857,6857,6857,6857,6858,6857,6857,6857,6857,6857,6857,6858,6857,6857,6857,6857]).
io(hours(ev(date(2027,12,9),1020,none,9,sales,once),16000,3), [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,144000,0,0,0,0,0,0]).
io(hours(ev(every,none,none,4,breasoning,week),4000,2), [95,96,95,95,95,96,95,95,95,96,95,95,95,96,95,95,95,96,95,95,95,95,96,95]).
io(hours(ev(weekday(4),1260,120,4,'body replacement',day),250,7), [200,200,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,200,200,200]).
io(hours(ev(every,1350,none,6,sales,once),250,2), [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1500,0]).
io(hours(ev(weekday(1),930,1260,4,sales,day),4000,5), [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2666,2667,2667,2666,2667,2667,0,0,0]).
io(hours(ev(date(2027,6,11),690,1050,8,medicine,day),1,4), [0,0,0,0,0,0,0,0,0,0,0,1,1,1,1,1,1,2,0,0,0,0,0,0]).
io(hours(ev(every,120,420,2,meditation,hour),250,3), [0,0,500,500,500,500,500,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]).
io(hours(ev(every,240,none,5,medicine,once),80,5), [0,0,0,0,400,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]).
io(due(ev(every,none,none,8,'body replacement',week),3), []).
io(due(ev(date(2027,7,29),30,none,5,meditation,once),5), [30]).
io(due(ev(weekday(7),0,1050,7,'time travel',once),5), [0]).
io(due(ev(weekday(6),210,none,5,meditation,once),2), [210]).
io(due(ev(every,990,none,5,medicine,once),5), [990]).
io(due(ev(date(2026,5,2),1380,none,4,essay,once),4), [1380]).
io(due(ev(every,1230,930,9,breasoning,once),4), [1230]).
io(due(ev(every,none,none,5,'body replacement',week),2), []).
io(due(ev(date(2027,7,12),none,none,3,meditation,once),1), [0]).
io(due(ev(date(2026,2,22),none,none,9,'body replacement',hour),3), [0,60,120,180,240,300,360,420,480,540,600,660,720,780,840,900,960,1020,1080,1140,1200,1260,1320,1380]).
io(due(ev(every,none,none,4,'body replacement',week),3), []).
io(due(ev(every,840,690,6,essay,once),3), [840]).
io(runs(2,16000), 2).
io(runs(1,16000), 1).
io(runs(1,80), 1).
io(runs(3,80), 3).
io(runs(1,16001), 2).
io(runs(2,32000), 4).
io(runs(8,4516), 8).
io(runs(10,28557), 20).
io(runs(12,23981), 24).
io(runs(1,43953), 3).
io(rows("[[,box],[a,1.5,0]]"), [['',box],[a,1.5,0]]).
io(rows("[[bot, 200*80]]"), [[bot,16000]]).
io(rows("[[meditation,15554],[time travel,16475],[body replacement,6586]]"), [[meditation,15554],['time travel',16475],['body replacement',6586]]).
io(rows("[[breasoning,163], [meditation,8657], [breasoning,2942], [sales,13092]]"), [[breasoning,163],[meditation,8657],[breasoning,2942],[sales,13092]]).
io(rows("[]"), []).
io(rows("[[body replacement,7629], [meditation,19189]]"), [['body replacement',7629],[meditation,19189]]).
io(rows("[[body replacement,19549]]"), [['body replacement',19549]]).
io(rows("[[body replacement,16194], [sales,9312]]"), [['body replacement',16194],[sales,9312]]).
io(rows("[[body replacement,4744],[meditation,16810],[body replacement,14066],[body replacement,16566]]"), [['body replacement',4744],[meditation,16810],['body replacement',14066],['body replacement',16566]]).
io(rows("[[breasoning,16528],[essay,527],[breasoning,19139],[breasoning,7535]]"), [[breasoning,16528],[essay,527],[breasoning,19139],[breasoning,7535]]).
io(count(sales,[[sales,80],[meditation,16000],[bot,16000],[customer,4000]]), 80).
io(count(sale,[[sales,80],[meditation,16000],[bot,16000],[customer,4000]]), 80).
io(count(bot,[[sales,80],[meditation,16000],[bot,16000],[customer,4000]]), 16000).
io(count(bots,[[sales,80],[meditation,16000],[bot,16000],[customer,4000]]), 16000).
io(count(customers,[[sales,80],[meditation,16000],[bot,16000],[customer,4000]]), 4000).
io(count(meditation,[[sales,80],[meditation,16000],[bot,16000],[customer,4000]]), 16000).
io(count(zebra,[[sales,80],[meditation,16000],[bot,16000],[customer,4000]]), none).
io(count(sal,[[sales,80],[meditation,16000],[bot,16000],[customer,4000]]), none).
io(line(1,meditation,80), "1 meditation = 80 breasonings = 1 HD").
io(line(12,meditation,250), "12 meditation = 3,000 breasonings = 37.5 HD").
io(line(15,essay,1), "15 essay = 15 breasonings = 0.1 HD").
io(line(1,'body replacement',4000), "1 body replacement = 4,000 breasonings = 50 HD").
io(line(8,medicine,85), "8 medicine = 680 breasonings = 8.5 HD").
io(line(1,medicine,1), "1 medicine = 1 breasonings = under 0.1 HD").
io(line(17,essay,1), "17 essay = 17 breasonings = 0.2 HD").
io(line(17,meditation,16000), "17 meditation = 272,000 breasonings = 3,400 HD").
io(line(16,'time travel',1), "16 time travel = 16 breasonings = 0.2 HD").
io(line(9,sales,16000), "9 sales = 144,000 breasonings = 1,800 HD").
io(line(7,sales,16000), "7 sales = 112,000 breasonings = 1,400 HD").
io(line(15,medicine,250), "15 medicine = 3,750 breasonings = 46.8 HD").
io(shells(a,[[d,f]]), [[a]]).
io(shells(a,[[a,e],[f,f],[b,a],[e,b]]), [[a],[e],[b]]).
io(shells(a,[[c,f],[f,f],[c,e],[e,b],[a,d]]), [[a],[d]]).
io(shells(a,[]), [[a]]).
io(shells(a,[[c,f],[a,f],[b,f],[d,c],[f,e],[c,d],[d,d]]), [[a],[f],[e]]).
io(shells(a,[[e,b]]), [[a]]).
io(shells(a,[[a,d],[a,c],[d,a],[e,d]]), [[a],[d,c]]).
io(shells(a,[[d,b],[b,a],[e,a],[b,f]]), [[a]]).
io(turn(180,['time travel',breasoning,sales,'body replacement',meditation]), 'time travel').
io(turn(100,[sales,medicine,'body replacement']), medicine).
io(turn(0,[sales]), sales).
io(turn(186,['body replacement',medicine,breasoning,'time travel']), breasoning).
io(others([medicine,'time travel'],['time travel',meditation,breasoning]), [medicine]).
io(others(['time travel'],[breasoning,medicine]), ['time travel']).
io(others([sales],[meditation,'body replacement','time travel',essay,sales]), [sales]).
io(others([medicine],[breasoning,essay,meditation]), [medicine]).
io(plan(3,a,[[c,16000],[d,16000]],[[d,c],[a,c],[a,a],[f,c],[f,b]]), [[c,3],[a,3]]).
io(plan(3,a,[[b,16000],[c,40000],[d,40000],[a,16000],[e,16000]],[[a,f],[d,e],[e,b],[f,a],[d,d]]), [[f,3],[a,3]]).
io(plan(5,a,[[e,16000],[d,80],[a,16000],[f,40000]],[[f,f],[f,c],[d,f],[b,c]]), [[a,5]]).
io(plan(5,a,[[b,16000],[a,16000]],[[d,c],[d,d],[b,e]]), [[a,5]]).
io(plan(4,a,[[c,80],[e,40000],[b,40000]],[[c,b]]), [[a,4]]).
io(plan(1,a,[[b,40000],[d,40000],[e,16000]],[[b,d],[c,c],[a,d],[c,e],[c,b],[f,e],[e,f],[b,a]]), [[d,3],[a,1]]).
io(plan(2,a,[[d,40000],[a,16000],[e,80],[b,16000],[c,16000]],[[a,d],[f,d]]), [[d,6],[a,2]]).
io(plan(3,a,[[b,80],[c,80],[d,80]],[[f,a],[f,f],[f,d],[a,e],[a,a],[b,b],[e,a]]), [[e,3],[a,3]]).
io(plan(4,a,[[b,16000],[e,80],[f,80],[a,16000],[d,40000]],[[e,b],[d,c],[b,e],[a,a],[e,c],[c,f],[b,d]]), [[a,4]]).
io(plan(5,a,[[d,40000],[c,16000],[b,40000],[f,16000],[a,80],[e,16000]],[[c,b]]), [[a,5]]).
io(plan(2,a,[[c,16000],[b,40000]],[[b,d]]), [[a,2]]).
io(plan(4,a,[[f,80],[a,16000],[b,80],[d,16000]],[[c,a],[e,d],[e,b],[b,d]]), [[a,4]]).
io(tally("box ",[heart,unused]), []).
io(tally("the sales, the, bot1box\nsales. box\nthe. Meditation, sales sales. sales. ",[sales,bot,heart,meditation]), [[bot,1],[meditation,1],[sales,5]]).
io(tally("the\nsales box\nbot. heart\nbot. the\nsales\nbot\nsales\nsales\nsales the, ",[unused]), []).
io(tally("the. the1sales. box. the. sales1",[sales]), [[sales,2]]).
io(tally("bot Meditation\nMeditation. Meditation\nbot\nbot box. box, heart, the. Meditation. heart heart, Meditation, ",[heart,sales]), [[heart,3]]).
io(tally("sales\nheart1the, Meditation sales. heart bot Meditation\nbox\nbot, bot\n",[unused,bot,meditation,sales]), [[bot,3],[meditation,2],[sales,2]]).
io(tally("the. the1the. the. bot\nbot, bot, bot. heart, the Meditation. bot1heart, ",[heart]), [[heart,2]]).
io(tally("sales ",[bot,heart,unused,sales]), [[sales,1]]).
