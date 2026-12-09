% Правила родства и свойства.
% Аргументы везде упорядочены одинаково:
%   brother(X, Y)  — X является братом Y;
%   svekor(S, N)   — S является свёкром N (отцом мужа N);
%   test(T, Z)     — T является тестем Z (отцом жены Z);
%   zjat(Z, T)     — Z является зятем T (мужем дочери T).
% Такая фиксация порядка важна, потому что большинство отношений
% несимметричны.

parent(X, Y) :-
	father(X, Y).
parent(X, Y) :-
	mother(X, Y).

% Супруги. married/2 хранит только один порядок, spouse/2 делает
% отношение симметричным.
spouse(X, Y) :-
	married(X, Y).
spouse(X, Y) :-
	married(Y, X).

% Полные братья и сёстры: общие отец и мать, но разные люди.
% Полусиблинги намеренно не смешиваются с полными.
sibling(X, Y) :-
	father(F, X),
	father(F, Y),
	mother(M, X),
	mother(M, Y),
	X \= Y.

son(X, Y) :-
	man(X),
	parent(Y, X).

daughter(X, Y) :-
	woman(X),
	parent(Y, X).

brother(X, Y) :-
	man(X),
	sibling(X, Y).

sister(X, Y) :-
	woman(X),
	sibling(X, Y).

grandfather(X, Y) :-
	man(X),
	parent(X, Z),
	parent(Z, Y).

grandmother(X, Y) :-
	woman(X),
	parent(X, Z),
	parent(Z, Y).

grandson(X, Y) :-
	man(X),
	parent(P, X),
	parent(Y, P).

granddaughter(X, Y) :-
	woman(X),
	parent(P, X),
	parent(Y, P).

great_grandfather(X, Y) :-
	man(X),
	parent(X, Z),
	grandfather(Z, Y).

great_grandmother(X, Y) :-
	woman(X),
	parent(X, Z),
	grandmother(Z, Y).

great_grandson(X, Y) :-
	man(X),
	parent(P, X),
	grandson(P, Y).

great_granddaughter(X, Y) :-
	woman(X),
	parent(P, X),
	granddaughter(P, Y).

uncle(X, Y) :-
	man(X),
	sibling(X, P),
	parent(P, Y).

aunt(X, Y) :-
	woman(X),
	sibling(X, P),
	parent(P, Y).

nephew(X, Y) :-
	man(X),
	parent(P, X),
	sibling(P, Y).

niece(X, Y) :-
	woman(X),
	parent(P, X),
	sibling(P, Y).

% Двоюродные братья и сёстры: их родители — родные брат или сестра.
cousin(X, Y) :-
	parent(PX, X),
	parent(PY, Y),
	sibling(PX, PY),
	X \= Y.

ancestor(X, Y) :-
	parent(X, Y).
ancestor(X, Y) :-
	parent(X, Z),
	ancestor(Z, Y).

descendant(X, Y) :-
	ancestor(Y, X).

% Свойство.

svekor(S, N) :-
	man(S),
	parent(S, H),
	spouse(H, N).

svekrov(S, N) :-
	woman(S),
	parent(S, H),
	spouse(H, N).

test(T, Z) :-
	man(T),
	parent(T, W),
	spouse(Z, W).

teshcha(T, Z) :-
	woman(T),
	parent(T, W),
	spouse(Z, W).

zjat(Z, T) :-
	man(Z),
	spouse(Z, D),
	parent(T, D).

snoha(S, P) :-
	woman(S),
	spouse(S, Son),
	parent(P, Son).

dever(D, N) :-
	man(D),
	sibling(D, H),
	spouse(H, N).

shurin(S, W) :-
	man(S),
	sibling(S, Wife),
	spouse(W, Wife).

zolovka(Z, N) :-
	woman(Z),
	sibling(Z, H),
	spouse(H, N).

svoyachenitsa(S, W) :-
	woman(S),
	sibling(S, Wife),
	spouse(W, Wife).

% Свояки — мужья сестёр.
svoyak(S, M) :-
	man(S),
	spouse(S, W1),
	spouse(M, W2),
	sibling(W1, W2),
	W1 \= W2.

% Сваты — родители супругов по отношению друг к другу.
svat(S, P) :-
	man(S),
	parent(S, C),
	spouse(C, SP),
	parent(P, SP).

svatya(S, P) :-
	woman(S),
	parent(S, C),
	spouse(C, SP),
	parent(P, SP).
