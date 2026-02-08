% ---------- ФАКТИ ----------

% стать
male(petro).
male(ivan).
male(andrii).
male(oleksii).
male(danylo).

female(olena).
female(maria).
female(nataliia).
female(marta).

% шлюб
married(petro, olena).
married(ivan, nataliia).
married(maria, oleksii).

% батьківство
parent(petro, ivan).
parent(olena, ivan).

parent(petro, maria).
parent(olena, maria).

parent(ivan, andrii).
parent(nataliia, andrii).

parent(ivan, marta).
parent(nataliia, marta).

parent(maria, danylo).
parent(oleksii, danylo).

% ---------- ПРАВИЛА ----------

% grandparent(X, Z) — X є дідусем або бабусею Z
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% sibling(X, Y) — X і Y мають спільного parent
sibling(X, Y) :-
    parent(P, X),
    parent(P, Y),
    X \= Y.
