% Точка входа: демонстрация работы базы знаний.
% show/3 собирает все решения цели, сортирует их и печатает список.
% Сортировка убирает дубли и делает вывод воспроизводимым.

show(Label, Template, Goal) :-
	findall(Template, Goal, Items0),
	sort(Items0, Items),
	write(Label), write(': '), write(Items), nl.

demo :-
	write('=== Британская королевская семья ==='), nl,

	show('Родители Уильяма', P, parent(P, william)),
	show('Дети Чарльза', C, parent(charles, C)),
	show('Братья и сёстры Уильяма', S, sibling(S, william)),
	show('Деды Джорджа', G, grandfather(G, george)),
	show('Бабушки Джорджа', G, grandmother(G, george)),
	show('Внуки Елизаветы II', V, grandson(V, elizabeth_ii)),
	show('Внучки Елизаветы II', V, granddaughter(V, elizabeth_ii)),
	show('Дяди Джорджа', U, uncle(U, george)),
	show('Тёти Джорджа', A, aunt(A, george)),
	show('Племянники Чарльза', N, nephew(N, charles)),
	show('Племянницы Чарльза', N, niece(N, charles)),
	show('Двоюродные Джорджа', C, cousin(C, george)),
	show('Потомки Елизаветы II', D, descendant(D, elizabeth_ii)),
	show('Предки Джорджа', A, ancestor(A, george)),

	write('--- Свойство ---'), nl,
	show('Свёкор Кэтрин', S, svekor(S, catherine)),
	show('Свекровь Кэтрин', S, svekrov(S, catherine)),
	show('Тесть Уильяма', T, test(T, william)),
	show('Тёща Уильяма', T, teshcha(T, william)),
	show('Зять Майкла Миддлтона', Z, zjat(Z, michael_middleton)),
	show('Сноха Чарльза', S, snoha(S, charles)),
	show('Деверь Кэтрин', D, dever(D, catherine)),
	show('Шурин Уильяма', S, shurin(S, william)),
	show('Золовка Софи', Z, zolovka(Z, sophie)),
	show('Свояченица Уильяма', S, svoyachenitsa(S, william)),
	show('Свояк Уильяма', S, svoyak(S, william)),
	show('Сват Чарльза', S, svat(S, charles)),
	show('Сватья Дианы', S, svatya(S, diana)).

main :-
	demo,
	halt.

:- initialization(main).
