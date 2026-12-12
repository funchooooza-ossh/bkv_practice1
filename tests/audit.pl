% Регрессионный аудит родственных отношений.
% Проверяет пол ролей в свойственных правилах, отсутствие самопар
% и согласованность состава семьи с фактами parent/married.
% Запуск: make audit

check(Name, Goal) :-
	findall(x, Goal, []),
	write('OK: '), write(Name), nl.
check(Name, Goal) :-
	findall(x, Goal, [_|_]),
	write('FAIL: '), write(Name), nl,
	halt(1).

main :-
	check('zolovka: Z и N — женщины',
		(zolovka(Z, N), (man(Z) ; man(N)))),
	check('dever: D — мужчина, N — женщина',
		(dever(D, N), (woman(D) ; man(N)))),
	check('shurin: S и W — мужчины',
		(shurin(S, W), (woman(S) ; woman(W)))),
	check('svoyachenitsa: S — женщина, W — мужчина',
		(svoyachenitsa(S, W), (man(S) ; woman(W)))),
	check('svekor: S — мужчина, N — женщина',
		(svekor(S, N), (woman(S) ; man(N)))),
	check('svekrov: S и N — женщины',
		(svekrov(S, N), (man(S) ; man(N)))),
	check('test: T и Z — мужчины',
		(test(T, Z), (woman(T) ; woman(Z)))),
	check('teshcha: T — женщина, Z — мужчина',
		(teshcha(T, Z), (man(T) ; woman(Z)))),
	check('zjat: Z — мужчина',
		(zjat(Z, _), woman(Z))),
	check('snoha: S — женщина',
		(snoha(S, _), man(S))),
	check('svoyak: S и M — мужчины',
		(svoyak(S, M), (woman(S) ; woman(M)))),
	check('svat: S и P — мужчины',
		(svat(S, P), (woman(S) ; woman(P)))),
	check('svatya: S и P — женщины',
		(svatya(S, P), (man(S) ; man(P)))),
	check('nevestka: W — женщина',
		(nevestka(W, _), man(W))),

	check('spouse: нет самопар', spouse(X, X)),
	check('sibling: нет самопар', sibling(X, X)),
	check('svoyak: нет самопар', svoyak(X, X)),
	check('svat: нет самопар', svat(X, X)),
	check('svatya: нет самопар', svatya(X, X)),
	check('nevestka: нет самопар', nevestka(X, X)),

	check('father: родитель указан в составе семьи',
		(father(X, _), \+ (man(X) ; woman(X)))),
	check('father: ребёнок указан в составе семьи',
		(father(_, X), \+ (man(X) ; woman(X)))),
	check('mother: родитель указан в составе семьи',
		(mother(X, _), \+ (man(X) ; woman(X)))),
	check('mother: ребёнок указан в составе семьи',
		(mother(_, X), \+ (man(X) ; woman(X)))),
	check('married: супруг указан в составе семьи',
		(married(X, _), \+ (man(X) ; woman(X)))),
	check('married: супруга указана в составе семьи',
		(married(_, X), \+ (man(X) ; woman(X)))),

	write('audit OK'), nl,
	halt.

:- initialization(main).
