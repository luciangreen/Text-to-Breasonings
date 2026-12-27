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
io(share(9,15), [0,1,0,1,1,0,1,0,1,1,0,1,0,1,1]).
io(share(397,6), [66,66,66,66,66,67]).
io(share(311,1), [311]).
io(share(397,5), [79,79,80,79,80]).
io(share(88,5), [17,18,17,18,18]).
io(share(242,20), [12,12,12,12,12,12,12,12,12,13,12,12,12,12,12,12,12,12,12,13]).
io(share(371,4), [92,93,93,93]).
io(share(284,2), [142,142]).
io(share(166,22), [7,8,7,8,7,8,7,8,7,8,8,7,8,7,8,7,8,7,8,7,8,8]).
io(share(265,17), [15,16,15,16,15,16,16,15,16,15,16,16,15,16,15,16,16]).
io(hours(ev(every,none,none,8,breasoning,week),1,5), [0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]).
io(hours(ev(weekday(3),180,none,9,meditation,once),1,4), [0,0,0,9,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]).
io(hours(ev(every,960,510,8,essay,hour),16000,7), [128000,128000,128000,128000,128000,128000,128000,128000,128000,0,0,0,0,0,0,0,128000,128000,128000,128000,128000,128000,128000,128000]).
io(hours(ev(every,990,none,5,essay,day),80,7), [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,400,0,0,0,0,0,0,0]).
io(hours(ev(weekday(1),600,450,7,meditation,day),80,6), [25,26,25,26,25,26,25,26,0,0,25,25,26,25,26,25,26,25,26,25,26,25,25,26]).
io(hours(ev(every,none,none,3,'body replacement',hour),250,2), [750,750,750,750,750,750,750,750,750,750,750,750,750,750,750,750,750,750,750,750,750,750,750,750]).
io(hours(ev(every,none,none,4,'body replacement',hour),1,4), [4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4]).
io(hours(ev(weekday(6),none,none,3,'body replacement',day),4000,5), [500,500,500,500,500,500,500,500,500,500,500,500,500,500,500,500,500,500,500,500,500,500,500,500]).
io(hours(ev(date(2027,6,11),690,1050,8,medicine,day),1,4), [0,0,0,0,0,0,0,0,0,0,0,1,1,1,1,1,1,2,0,0,0,0,0,0]).
io(hours(ev(every,120,420,2,meditation,hour),250,3), [0,0,500,500,500,500,500,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]).
io(hours(ev(every,240,none,5,medicine,once),80,5), [0,0,0,0,400,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]).
io(hours(ev(every,none,none,8,'body replacement',week),250,1), [11,12,12,12,12,12,12,12,12,12,11,12,12,12,12,12,12,12,12,12,12,11,12,12]).
io(hours(ev(weekday(6),120,30,2,breasoning,hour),250,1), [500,0,500,500,500,500,500,500,500,500,500,500,500,500,500,500,500,500,500,500,500,500,500,500]).
io(hours(ev(every,none,none,4,meditation,week),250,7), [6,6,6,5,6,6,6,6,6,6,6,6,6,6,6,6,6,6,6,6,6,6,6,6]).
io(hours(ev(every,1050,510,3,meditation,once),16000,6), [3000,3000,3000,3000,3000,3000,3000,3000,3000,0,0,0,0,0,0,0,0,3000,3000,3000,3000,3000,3000,3000]).
io(hours(ev(every,none,none,5,meditation,once),80,2), [16,17,17,16,17,17,16,17,17,16,17,17,16,17,17,16,17,17,16,17,17,16,17,17]).
io(hours(ev(every,390,960,3,'time travel',hour),250,7), [0,0,0,0,0,0,750,750,750,750,750,750,750,750,750,750,0,0,0,0,0,0,0,0]).
io(hours(ev(every,30,none,9,sales,once),16000,4), [144000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]).
io(due(ev(every,1230,930,9,breasoning,once),4), [1230]).
io(due(ev(every,none,none,5,'body replacement',week),2), []).
io(due(ev(date(2027,7,12),none,none,3,meditation,once),1), [0]).
io(due(ev(date(2026,2,22),none,none,9,'body replacement',hour),3), [0,60,120,180,240,300,360,420,480,540,600,660,720,780,840,900,960,1020,1080,1140,1200,1260,1320,1380]).
io(due(ev(every,none,none,4,'body replacement',week),3), []).
io(due(ev(every,840,690,6,essay,once),3), [840]).
io(due(ev(weekday(3),330,720,2,medicine,once),3), [330]).
io(due(ev(every,none,none,4,sales,week),5), []).
io(due(ev(weekday(7),750,none,7,meditation,once),3), [750]).
io(due(ev(every,990,none,3,'body replacement',hour),6), [990]).
io(due(ev(every,none,none,7,breasoning,week),3), []).
io(due(ev(weekday(6),270,1350,9,'body replacement',day),4), [270]).
io(rows("[[,box],[a,1.5,0]]"), [['',box],[a,1.5,0]]).
io(rows("[[bot, 200*80]]"), [[bot,16000]]).
io(rows("[[sales,17163], [breasoning,16528], [essay,527], [breasoning,19139]]"), [[sales,17163],[breasoning,16528],[essay,527],[breasoning,19139]]).
io(rows("[[meditation,1022]]"), [[meditation,1022]]).
io(rows("[[body replacement,11820]]"), [['body replacement',11820]]).
io(rows("[[breasoning,14792], [essay,1664], [body replacement,618]]"), [[breasoning,14792],[essay,1664],['body replacement',618]]).
io(rows("[[body replacement,8014], [medicine,8644], [meditation,14974], [breasoning,2298]]"), [['body replacement',8014],[medicine,8644],[meditation,14974],[breasoning,2298]]).
io(rows("[[essay,3013],\n[body replacement,17236],\n[meditation,15528],\n[time travel,2440]]"), [[essay,3013],['body replacement',17236],[meditation,15528],['time travel',2440]]).
io(rows("[[body replacement,6725]]"), [['body replacement',6725]]).
io(rows("[[medicine,12536],[meditation,15697],[body replacement,9415]]"), [[medicine,12536],[meditation,15697],['body replacement',9415]]).
io(rows("[[body replacement,6498], [meditation,19652], [sales,10872], [time travel,9976]]"), [['body replacement',6498],[meditation,19652],[sales,10872],['time travel',9976]]).
io(rows("[[sales,409], [medicine,1988], [medicine,8808], [body replacement,3262]]"), [[sales,409],[medicine,1988],[medicine,8808],['body replacement',3262]]).
io(rows("[[body replacement,16044]]"), [['body replacement',16044]]).
io(rows("[[time travel,15227],\n[medicine,15282],\n[breasoning,3884],\n[essay,6530]]"), [['time travel',15227],[medicine,15282],[breasoning,3884],[essay,6530]]).
io(count(sales,[[sales,80],[meditation,16000],[bot,16000],[customer,4000]]), 80).
io(count(sale,[[sales,80],[meditation,16000],[bot,16000],[customer,4000]]), 80).
io(count(bot,[[sales,80],[meditation,16000],[bot,16000],[customer,4000]]), 16000).
io(count(bots,[[sales,80],[meditation,16000],[bot,16000],[customer,4000]]), 16000).
io(count(customers,[[sales,80],[meditation,16000],[bot,16000],[customer,4000]]), 4000).
io(count(meditation,[[sales,80],[meditation,16000],[bot,16000],[customer,4000]]), 16000).
io(count(zebra,[[sales,80],[meditation,16000],[bot,16000],[customer,4000]]), none).
io(count(sal,[[sales,80],[meditation,16000],[bot,16000],[customer,4000]]), none).
io(line(3,medicine,1), "3 medicine = 3 breasonings = under 0.1 HD").
io(line(10,medicine,1), "10 medicine = 10 breasonings = 0.1 HD").
io(line(17,medicine,85), "17 medicine = 1,445 breasonings = 18 HD").
io(line(13,sales,80), "13 sales = 1,040 breasonings = 13 HD").
io(line(3,essay,1), "3 essay = 3 breasonings = under 0.1 HD").
io(line(5,'body replacement',4000), "5 body replacement = 20,000 breasonings = 250 HD").
io(line(9,'time travel',80), "9 time travel = 720 breasonings = 9 HD").
io(line(20,breasoning,16000), "20 breasoning = 320,000 breasonings = 4,000 HD").
io(line(17,'time travel',1), "17 time travel = 17 breasonings = 0.2 HD").
io(line(12,sales,250), "12 sales = 3,000 breasonings = 37.5 HD").
io(line(16,medicine,1), "16 medicine = 16 breasonings = 0.2 HD").
io(line(6,meditation,250), "6 meditation = 1,500 breasonings = 18.7 HD").
io(shells(a,[[d,c],[f,b],[a,c],[c,d]]), [[a],[c],[d]]).
io(shells(a,[[b,f]]), [[a]]).
io(shells(a,[]), [[a]]).
io(shells(a,[[c,c],[a,d],[d,e],[a,c]]), [[a],[d,c],[e]]).
io(shells(a,[[c,a],[a,f],[c,f],[b,b],[c,d]]), [[a],[f]]).
io(shells(a,[[c,b],[c,d],[a,f],[d,e],[e,b],[f,a],[d,d]]), [[a],[f]]).
io(shells(a,[[b,f],[c,d],[a,e],[b,b],[d,d],[c,c],[f,f],[f,c]]), [[a],[e]]).
io(shells(a,[[f,b],[c,d],[e,f],[d,a],[b,f],[b,a]]), [[a]]).
io(shells(a,[[e,d],[e,b],[d,c]]), [[a]]).
io(shells(a,[[d,b],[e,b],[b,a],[b,c],[e,a],[c,b],[c,c]]), [[a]]).
io(shells(a,[[b,a],[f,d],[d,d],[f,e],[b,d],[c,c],[a,d],[c,e],[c,b]]), [[a],[d]]).
io(shells(a,[[e,f],[b,a],[c,b],[d,d],[f,d],[d,c],[a,b],[a,d]]), [[a],[b,d],[c]]).
io(shells(a,[[e,d],[a,a],[d,e],[d,d],[b,a],[b,b],[b,e]]), [[a]]).
io(shells(a,[[f,f]]), [[a]]).
io(tally("Meditation heart sales, bot1sales. bot. heart\nbox sales the1heart, ",[meditation,bot,unused,sales]), [[bot,2],[meditation,1],[sales,3]]).
io(tally("heart. ",[meditation,unused,heart,sales]), [[heart,1]]).
io(tally("heart, heart, sales\nbox. sales bot\nbox\nsales. ",[heart,meditation]), [[heart,2]]).
io(tally("Meditation box. box\nthe\n",[sales,meditation]), [[meditation,1]]).
io(tally("heart bot\nbot. bot, Meditation, the. sales1Meditation1bot, Meditation\nbox heart, ",[sales,bot,unused,meditation]), [[bot,4],[meditation,3],[sales,1]]).
io(tally("sales bot\nMeditation. box sales, the, bot1",[sales,meditation,heart,bot]), [[bot,2],[meditation,1],[sales,2]]).
io(tally("the. Meditation, sales sales. sales. Meditation heart, Meditation. the\nsales box\nbot. heart\nbot. ",[heart,sales,meditation]), [[heart,2],[meditation,3],[sales,4]]).
io(tally("bot\nsales\nsales\nsales the, box heart. ",[meditation,unused,heart]), [[heart,1]]).
io(tally("the. ",[meditation,sales,unused]), []).
io(tally("heart sales, sales\nbox\nMeditation. Meditation\nbot\nbot box. box, heart, the. Meditation. ",[sales,bot,heart,unused,meditation]), [[bot,2],[heart,2],[meditation,3],[sales,2]]).
io(tally("sales Meditation1heart. bot\nsales the1sales, ",[heart]), [[heart,1]]).
io(tally("box\nbot, bot\nMeditation1box, box1box the. ",[unused,meditation,bot]), [[bot,2],[meditation,1]]).
