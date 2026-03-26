%--------- Colored Blocks -----------
%%% Colored Block (from Discrete Math wit
%%%    Applications Pg 96)
%%%
%%% isabove( x, y )  means x is above y.
%%% color( x, y )  means the color of x is y.
%%%
%%%  Try the following queries:
%%%      color( b1, blue ).
%%%      color( Col, blue ).
%%%      isabove( g, w1 ).
%%%      isabove( X, w1 ).
isabove( g,  b1 ).
isabove( b1, w1 ).
isabove( w2, b2 ).
isabove( b2, b3 ).

color( g,   gray ).
color( b1,  blue ).
color( b2,  blue ).
color( b3,  blue ).
color( w1,  white ).
color( w2,  white ).
isabove(X, Z) :- isabove(X, Y), isabove(Y, Z), !, true.

colorOnTop(Color) :- isabove(Block, _), color(Block, Color).

colorOnTop(ColorList) :- listof(Color, (isabove(Block, _), color(Block, Color)), ColorList).
