reachable(X,Y,XX,Y) :-
    number(X,Y,N), area(XX,Y,A), X != XX.

reachable(X,Y,X,YY) :-
    number(X,Y,N), area(X,YY,A), Y != YY.

1 { target(X,Y,XX,YY) : reachable(X,Y,XX,YY) } 1 :-
    number(X,Y,N).

occupied(A) :-
    target(X,Y,XX,YY), area(XX,YY,A).

:- area(X,Y,A), not occupied(A).

path(X,Y,C,Y) :-
    target(X,Y,XX,Y), cell(C,Y),
    X <= C, C <= XX.

path(X,Y,C,Y) :-
    target(X,Y,XX,Y), cell(C,Y),
    XX <= C, C <= X.


path(X,Y,X,C) :-
    target(X,Y,X,YY), cell(X,C),
    Y <= C, C <= YY.

path(X,Y,X,C) :-
    target(X,Y,X,YY), cell(X,C),
    YY <= C, C <= Y.

:- path(X,Y,C,D), path(XX,YY,C,D), X != XX.
:- path(X,Y,C,D), path(XX,YY,C,D), Y != YY.

:- goal(A,G),
   #sum { N,X,Y : number(X,Y,N),
                   target(X,Y,XX,YY),
                   area(XX,YY,A) } != G.
                   
#show target/4.