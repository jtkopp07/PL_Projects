%--------- Road Map  -----------
%%% Road Map
%%%
%%% Try the following queries:
%%%     road( miami, stonybrook ).
%%%     road( City, paris ).
%%%     path( rochester, miami ).
%%%     path( ny, albany ).
%%%     path( City, albany ).
%%%     path( ny, london ).
%%%
%%% road(x y) means road goes from x to y

     road( chicago,    detroit ).
     road( albany,     ny ).
     road( rochester,  albany ).
     road( miami,      ny ).
     road( stonybrook, ny ).
     road( ny,         rochester ).
     road( london,     paris) .
     road( berlin,     munich ).
     road( munich,     paris ).
     road( paris,      cologne ).
     road( cologne,    berlin ). 
     road( rome,       venice ).

% path(X, Y) :- there is road from X to Y.
  path(X, Y) :- road(X, Y).

% also path(X, Y) :- there is a road from X
%   to Z, a path from Z to Y.
path(X, Y) :- road(X, Z), path(Z, Y).