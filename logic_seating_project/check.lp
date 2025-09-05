%*
- LINUX call scheme:

  clingo --outf=1 seating.lp instanceXY.lp | grep -v -e "^ANSWER" -e "^COST" -e "^OPTIMUM" | clingo - check.lp instanceXY.lp solutionXY.lp

- LINUX example call:

  clingo --outf=1 seating.lp instance01.lp | grep -v -e "^ANSWER" -e "^COST" -e "^OPTIMUM" | clingo - check.lp instance01.lp solution01.lp
*%

%*
- WINDOWS call scheme:

  clingo --outf=1 seating.lp instanceXY.lp | findstr /v "^ANSWER ^COST ^OPTIMUM" | clingo - check.lp instanceXY.lp solutionXY.lp

- WINDOWS example call:

  clingo --outf=1 seating.lp instance01.lp | findstr /v "^ANSWER ^COST ^OPTIMUM" | clingo - check.lp instance01.lp solution01.lp
*%

:- grade(S,_), #count{X,Y : at(S,X,Y)} != 1.
:- at(S,X,Y), S != supervisor, not grade(S,_).

:- supervisors(N), #count{X,Y : at(supervisor,X,Y)} != N.
:- at(supervisor,X1,Y1), at(supervisor,X2,Y2), DX = X1-X2, DY = Y1-Y2, D = DX*DX + DY*DY, 0 < D, D < 5.

:- at(S1,X,Y), at(S2,X,Y), S1 < S2.
:- at(S,X,Y), rows(R), X != Z : Z = 1..R.
:- at(S,X,Y), cols(C), Y != Z : Z = 1..C.

compare(S,X,Y,1)  :- at(S,X,Y).
compare(S,X,Y,-1) :- solution(S,X,Y).

blocked(S,C) :- compare(S,X,Y,C), compare(supervisor,X1,Y1,C), |X-X1| < 2, |Y-Y1| < 2.
cheater(S,C) :- compare(S,X,Y,C), compare(S1,X1,Y1,C), DX = X-X1, DY = |Y-Y1|, 0 <= DX, DX+DY < 2,
                grade(S,G), grade(S1,G1), G1 < G, not blocked(S,C).
:- #sum{C,S : cheater(S,C)} != 0.

:~ cheater(S,1). [1,S]
:~ . [0]

#show at/3.
