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
% Во всех правилах проверяется пол не только субъекта, но и адресата:
% spouse/2 симметричен, поэтому без этого zolovka/2 выводит сестру жены,
% а dever/2 — брата жены.

svekor(S, N) :-
	man(S),
	woman(N),
	parent(S, H),
	spouse(H, N),
	man(H).

svekrov(S, N) :-
	woman(S),
	woman(N),
	parent(S, H),
	spouse(H, N),
	man(H).

test(T, Z) :-
	man(T),
	man(Z),
	parent(T, W),
	spouse(Z, W),
	woman(W).

teshcha(T, Z) :-
	woman(T),
	man(Z),
	parent(T, W),
	spouse(Z, W),
	woman(W).

zjat(Z, T) :-
	man(Z),
	spouse(Z, D),
	woman(D),
	parent(T, D).

snoha(S, P) :-
	woman(S),
	spouse(S, Son),
	man(Son),
	parent(P, Son).

dever(D, N) :-
	man(D),
	woman(N),
	sibling(D, H),
	spouse(H, N),
	man(H).

shurin(S, W) :-
	man(S),
	man(W),
	sibling(S, Wife),
	spouse(W, Wife),
	woman(Wife).

zolovka(Z, N) :-
	woman(Z),
	woman(N),
	sibling(Z, H),
	spouse(H, N),
	man(H).

svoyachenitsa(S, W) :-
	woman(S),
	man(W),
	sibling(S, Wife),
	spouse(W, Wife),
	woman(Wife).

% Свояки — мужья сестёр.
svoyak(S, M) :-
	man(S),
	man(M),
	spouse(S, W1),
	spouse(M, W2),
	woman(W1),
	woman(W2),
	sibling(W1, W2),
	W1 \= W2.

% Сваты — отцы супругов по отношению друг к другу.
svat(S, P) :-
	man(S),
	man(P),
	parent(S, C),
	spouse(C, SP),
	parent(P, SP).

svatya(S, P) :-
	woman(S),
	woman(P),
	parent(S, C),
	spouse(C, SP),
	parent(P, SP).

% Невестка — жена брата; жена сына для его матери;
% жена одного брата по отношению к жене другого.
nevestka(W, S) :-
	woman(W),
	spouse(W, B),
	man(B),
	sibling(B, S),
	W \= S.

nevestka(W, M) :-
	woman(W),
	spouse(W, Son),
	man(Son),
	mother(M, Son),
	W \= M.

nevestka(W1, W2) :-
	woman(W1),
	woman(W2),
	spouse(W1, B1),
	spouse(W2, B2),
	man(B1),
	man(B2),
	sibling(B1, B2),
	B1 \= B2,
	W1 \= W2.
