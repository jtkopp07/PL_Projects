% ---------  Family Tree -------

female( eve      ).
female( pat      ).
female( amy      ).
female( liz      ).
female( beth     ).
female( tina     ).
female( sue      ).
female( jeniffer ).
female( kim      ).
female( anna     ).
female( jill     ).
female( nancy    ).

male( adam  ).
male( joe   ).
male( al    ).
male( mike  ).
male( pete  ).
male( paul  ).
male( phil  ).
male( rob   ).
male( lou   ).
male( cr    ).
male( david ).
male( sid   ).

% parent of relationship
parent( adam,     pat   ).
parent( adam,     amy   ).
parent( adam,     mike  ).
parent( eve,      pat   ).
parent( eve,      amy   ).
parent( eve,      mike  ).
parent( joe,      beth  ).
parent( joe,      pete  ).
parent( pat,      beth  ).
parent( pat,      pete  ).
parent( al,       paul  ).
parent( amy,      paul  ).
parent( mike,     sue   ).
parent( mike,     rob   ).
parent( liz,      sue   ).
parent( liz,      rob   ).
parent( pete,     lou   ).
parent( pete,     kim   ).
parent( pete,     cr    ).
parent( tina,     lou   ).
parent( tina,     kim   ).
parent( tina,     cr    ).
parent( phil,     anna  ).
parent( sue,      anna  ).
parent( rob,      david ).
parent( rob,      jill  ).
parent( jeniffer, david ).
parent( jeniffer, jill  ).
parent( lou,      sid   ).
parent( nancy,    sid   ).


% implications rules

ancestor(Older, Younger) :- parent(Older, Younger).
ancestor(Older, Younger) :- parent(Older, Middle), ancestor(Middle, Younger).

descendent(Younger, Older) :- child(Younger, Older).
descendent(Younger, Older) :- child(Younger, Middle),                                               descendent(Middle, Older).

different(A, B) :- (A = B), !, fail.

different(A, B) :- true.

child(Child, Parent) :- parent(Parent, Child).

mother(Mother, Child) :- female(Mother), parent(Mother, Child).

sibling(Person1, Person2) :- parent(Parent, Person1), parent(Parent, Person2), different(Person1, Person2).

first_cousin(Person1, Person2) :- parent(Parent1, Person1), parent(Parent2, Person2), sibling(Parent1, Parent2), different(Person1, Person2).
