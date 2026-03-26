%--------- likes -----------

% Jenn likes every toy she plays with.
% Doll is a toy.
% Garfield is a toy.
% Rover is a dog.
% Jenn plays with Garfield.
% Jenn likes rover.
% Alice likes everything Jenn likes.

% IMPORTANT: Add a clause for
%      "Alice likes everything Jenn likes."

% Try queries: 
%    likes(jenn, doll).
%    likes(jenn, garfield).
%    likes(jenn, Thing).
%    likes(alice, Thing).
%    likes(Person, Thing).
%  make up a query to ask "What toys does alice like?"
%

likes(jenn, X) :- toy(X), plays_with(jenn, X).
toy(doll).
toy(garfield).
dog(rover).
plays_with(jenn, garfield).
likes(jenn, rover).
likes(jenn, Y) :- everything(Y), alice_likes(jenn , Y)