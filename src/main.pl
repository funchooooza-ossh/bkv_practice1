% Точка входа: полный отчёт о семье.
% show_list/3 печатает компактный список (состав семьи).
% show_relation/3 печатает каждую связь отдельной строкой
% в формате Отношение[Кто, Кому].
% sym_pair/3 канонизирует пару для симметричных отношений,
% чтобы не печатать одновременно X-Y и Y-X.

show_list(Label, Template, Goal) :-
	findall(Template, Goal, Items0),
	sort(Items0, Items),
	write(Label), write(': '), write(Items), nl.

show_relation(Label, Template, Goal) :-
	findall(Template, Goal, Items0),
	sort(Items0, Items),
	print_relation(Label, Items).

print_relation(_, []).
print_relation(Label, [A-B|Rest]) :-
	write(Label), write('['), write(A), write(', '), write(B), write(']'), nl,
	print_relation(Label, Rest).

sym_pair(X, Y, A-B) :-
	(   X @< Y
	->  A = X, B = Y
	;   A = Y, B = X
	).

demo :-
	write('=== 1. Состав семьи ==='), nl,
	show_list('Мужчины', X, man(X)),
	show_list('Женщины', X, woman(X)),
	findall(X, (man(X) ; woman(X)), People0),
	sort(People0, People),
	length(People, N),
	write('Всего людей: '), write(N), nl,

	write('=== 2. Первичные связи ==='), nl,
	show_relation('Брак', X-Y, married(X, Y)),
	show_relation('Брат', X-Y, brother(X, Y)),
	show_relation('Брат/Сестра', P, (sibling(X, Y), sym_pair(X, Y, P))),
	show_relation('Дочь', X-Y, daughter(X, Y)),
	show_relation('Мать', X-Y, mother(X, Y)),
	show_relation('Отец', X-Y, father(X, Y)),
	show_relation('Родитель', X-Y, parent(X, Y)),
	show_relation('Сестра', X-Y, sister(X, Y)),
	show_relation('Супруги', P, (spouse(X, Y), sym_pair(X, Y, P))),
	show_relation('Сын', X-Y, son(X, Y)),

	write('=== 3. Вторичные связи ==='), nl,
	show_relation('Бабушка', X-Y, grandmother(X, Y)),
	show_relation('Внук', X-Y, grandson(X, Y)),
	show_relation('Внучка', X-Y, granddaughter(X, Y)),
	show_relation('Двоюродные', P, (cousin(X, Y), sym_pair(X, Y, P))),
	show_relation('Деверь', X-Y, dever(X, Y)),
	show_relation('Дед', X-Y, grandfather(X, Y)),
	show_relation('Дядя', X-Y, uncle(X, Y)),
	show_relation('Золовка', X-Y, zolovka(X, Y)),
	show_relation('Зять', X-Y, zjat(X, Y)),
	show_relation('Невестка', X-Y, nevestka(X, Y)),
	show_relation('Племянник', X-Y, nephew(X, Y)),
	show_relation('Племянница', X-Y, niece(X, Y)),
	show_relation('Потомок', X-Y, descendant(X, Y)),
	show_relation('Прабабушка', X-Y, great_grandmother(X, Y)),
	show_relation('Правнук', X-Y, great_grandson(X, Y)),
	show_relation('Правнучка', X-Y, great_granddaughter(X, Y)),
	show_relation('Прадед', X-Y, great_grandfather(X, Y)),
	show_relation('Предок', X-Y, ancestor(X, Y)),
	show_relation('Сват', P, (svat(X, Y), sym_pair(X, Y, P))),
	show_relation('Сватья', P, (svatya(X, Y), sym_pair(X, Y, P))),
	show_relation('Свекровь', X-Y, svekrov(X, Y)),
	show_relation('Свёкор', X-Y, svekor(X, Y)),
	show_relation('Свояк', P, (svoyak(X, Y), sym_pair(X, Y, P))),
	show_relation('Свояченица', X-Y, svoyachenitsa(X, Y)),
	show_relation('Сноха', X-Y, snoha(X, Y)),
	show_relation('Тесть', X-Y, test(X, Y)),
	show_relation('Тётя', X-Y, aunt(X, Y)),
	show_relation('Тёща', X-Y, teshcha(X, Y)),
	show_relation('Шурин', X-Y, shurin(X, Y)).

main :-
	demo,
	halt.

:- initialization(main).
