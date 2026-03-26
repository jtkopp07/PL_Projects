%--------- occupant house -----------

% A Simple Puzzle, can you determine who lives
% in which house?

% Alice does not live in 105.
% Bob does not live in 101,
% Chuck does not live in either 101 or 105.
% David lives in a house further north than Bob.
% Elsa does not live in a house adjacent to Chuck.
% Chuck does not live in a house adjacent to Bob.


% different(X, Y) :- same(X, Y), !, fail.
different(X, Y) :- (X=Y), !, fail.

different(X, Y) :- true.

address(101).
address(102).
address(103).
address(104).
address(105).

adjacent(101, 102).
adjacent(102, 101).
adjacent(102, 103).
adjacent(103, 102).
adjacent(103, 104).
adjacent(104, 103).
adjacent(104, 105).
adjacent(105, 104).

nonadjacent(X, Y) :- adjacent(X, Y), !, fail.

% nonadjacent(X, Y) :- true.
nonadjacent(X, Y).

north(X, Y) :- 
%  address(X), address(Y), less(Y, X).
   address(X), address(Y), (Y < X).

canlive(alice, Alice_house) :-
   address(Alice_house), different(Alice_house, 105).

canlive(bob, Bob_house) :- 
   address(Bob_house), different(Bob_house, 101).

canlive(chuck, Bob_house, Chuck_house) :-
   address(Chuck_house), different(Chuck_house, 101), 
   different(Chuck_house, 105),
   nonadjacent(Chuck_house, Bob_house).

canlive(david, David_house, Bob_house) :- address(David_house),
   north(David_house, Bob_house). 

canlive(elsa, Elsa_house, Chuck_house) :- address(Elsa_house), 
    nonadjacent(Elsa_house, Chuck_house).

solve(Alice_house,Bob_house,Chuck_house,David_house,Elsa_house) :-
    canlive(alice, Alice_house), canlive(bob, Bob_house), 
       different(Bob_house, Alice_house),

    canlive(chuck, Bob_house, Chuck_house),       
         different(Chuck_house, Alice_house), 
       different(Chuck_house, Bob_house),

    canlive(david, David_house, Bob_house), 
       different(David_house, Alice_house), 
       different(David_house, Bob_house), 
       different(David_house, Chuck_house),

    canlive(elsa, Elsa_house, Chuck_house), 
       different(Elsa_house, Alice_house), 
       different(Elsa_house, Bob_house), 
       different(Elsa_house, Chuck_house),
       different(Elsa_house, David_house).
