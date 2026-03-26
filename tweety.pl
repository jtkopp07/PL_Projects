% Tweety bird is yellow.
% Sylvester the cat is black.
% Anything that is yellow is visible.
% Anything that is visible gets eaten.
%
% Does tweety get eaten?
%

color(tweety, yellow).
color(sylvester, black).
visible(X) :- color(X, yellow).
eaten(Y) :- visible(Y).