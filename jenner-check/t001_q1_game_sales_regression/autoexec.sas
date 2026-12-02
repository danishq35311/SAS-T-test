/* cap input rows for the captured run */
options obs=100;

/* stand-in for the author's videogamesales_main.sas7bdat (same column names) */
data work.videogames;
length genre $ 12 rating $ 4 platform $ 5;
input genre rating year_of_release platform global_sales critic_score critic_count user_score user_count;
datalines;
Action E 2004 PS3 4.6 68 104 8.5 484
Adventure E10 2005 X360 2.84 68 28 5.8 831
Fighting T 2006 Wii 3.03 72 28 5.6 104
Misc M 2007 PC 1.52 68 108 4.3 718
Platform AO 2008 DS 8.31 80 62 2.3 677
Puzzle RP 2009 PSP 2.03 87 6 6.6 859
Racing AO 2010 PS2 1.23 44 35 2.4 622
RolePlaying E 2011 XB 2.75 89 112 5.5 208
Shooter AO 2012 PC 1.61 80 15 4.2 476
Simulation RP 2013 DS 10.4 66 112 9.5 93
Sports RP 2014 DS 2.4 60 8 7.7 79
Strategy AO 2015 X360 1.87 65 13 2.8 25
Misc RP 2007 PS3 7.41 43 55 5.5 437
Platform E 2014 PC 1.89 61 57 2.7 784
Strategy E 2007 Wii 1.96 46 67 2.1 189
Shooter RP 2011 PC 3.49 52 58 9.4 667
Racing M 2010 X360 4.39 53 107 2.0 614
Fighting T 2007 PS3 2.84 65 78 9.5 110
RolePlaying E 2007 Wii 2.69 56 111 2.1 311
Adventure M 2005 X360 1.52 53 81 6.4 385
Simulation T 2006 XB 1.64 70 54 8.2 195
Misc RP 2008 Wii 3.99 92 25 6.6 765
Racing RP 2014 PC 2.31 70 18 6.5 119
Strategy E 2007 DS 2.61 85 120 4.9 618
Fighting M 2012 DS 1.95 86 66 9.3 580
Misc RP 2008 X360 1.18 53 57 7.6 464
Fighting E10 2004 PS3 2.58 58 21 4.8 102
Puzzle T 2011 Wii 2.87 82 22 7.5 612
Puzzle E 2011 PS3 1.74 84 81 4.3 659
Strategy E 2005 XB 13.43 59 14 4.4 471
Action AO 2015 PSP 1.97 87 48 7.5 368
Racing E 2005 XB 2.95 90 6 2.2 647
Simulation RP 2010 PS2 0.94 40 86 6.6 126
Puzzle T 2015 PS2 3.25 64 63 9.0 459
Shooter M 2012 X360 0.97 41 7 4.3 243
Simulation RP 2011 X360 2.13 82 6 8.9 384
Simulation T 2014 Wii 3.38 52 48 5.9 683
Puzzle M 2007 XB 1.67 65 60 7.0 831
Misc E10 2010 PC 1.93 77 22 8.9 516
Adventure T 2015 PS3 1.34 57 65 8.2 289
;
run;
