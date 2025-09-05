% Team Members:
% - Safet Vrgovcevic
% - Ermin Buljubasic
% - Jakob Salvenmoser
% Project assisted by ChatGPT 4.0 for explanation and logic rule understanding.
%* DATA *%

value(A,V) :- input(A,_,V).
number(N) :- input(A,N,_).
attr(A) :- input(A,_,_).

%* IMPLEMENTATION *%

1 { match(A,N,V) : value(A,V) } 1 :- number(N), attr(A).
:- match(A,N1,V), match(A,N2,V), N1 != N2.

% Ensure every primary attribute value is matched
:- index(A), input(A,N,V), not match(A,N,V).

% same clues (generic, supports multiple values per position)
:- clue(C,same), same_unmatch(C,N) : number(N).
same_unmatch(C,N) :- clue(C,same), number(N), object(C,I,_,_), not match(A,N,V) : object(C,I,A,V).

% diff clues (only compare different positions)
:- clue(C,diff), object(C,I1,A1,V1), object(C,I2,A2,V2), match(A1,N,V1), match(A2,N,V2), number(N), I1 < I2.

% less/next helpers (dynamic, for any attribute)
less_num(T,X,Y) :- input(T,NX,X), input(T,NY,Y), NX < NY.
next_num(T,X,Y) :- input(T,NX,X), input(T,NY,Y), |NX-NY| == 1.

% less clues (enforce order on target attribute)
:- clue(C,less), target(C,T), object(C,I1,A1,V1), object(C,I2,A2,V2), match(A1,N1,V1), match(A2,N2,V2), match(T,N1,W1), match(T,N2,W2), not less_num(T,W1,W2), I1 < I2.

% next clues (enforce consecutive order on target attribute)
:- clue(C,next), target(C,T), object(C,I1,A1,V1), object(C,I2,A2,V2), match(A1,N1,V1), match(A2,N2,V2), match(T,N1,W1), match(T,N2,W2), not next_num(T,W1,W2), I2 = I1+1.

% Output match/4 atoms
match(A1,V1,A2,V2) :- match(A1,N,V1), match(A2,N,V2), index(A1), not index(A2).

#show match/4.
