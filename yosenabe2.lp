
reachable(X,Y,XX,Y) :-
    number(X,Y,N), area(XX,Y,A), X != XX.

reachable(X,Y,X,YY) :-
    number(X,Y,N), area(X,YY,A), Y != YY.


1 { target(X,Y,XX,YY) : reachable(X,Y,XX,YY) } 1 :-
    number(X,Y,N).


occupied(A) :-
    target(X,Y,XX,YY), area(XX,YY,A).


:- area(X,Y,A), not occupied(A).

#show target/4.