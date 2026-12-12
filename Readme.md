# Генеалогическое дерево на Prolog

Задание 2 по материалам курса «Технология программирования»: описать
генеалогическое дерево на Prolog и реализовать правила родственных
отношений.

В качестве дерева выбрана британская королевская семья из `Family.jpg`.
Дополнительно скачиваются `R.txt`, `royal.pro`, `pushkin-gen-7.jpg` и
`i_003.png` — словарь терминов родства и альтернативные деревья.

## Что реализовано

Кровное родство:

- `parent/2`, `sibling/2`;
- `son/2`, `daughter/2`;
- `brother/2`, `sister/2`;
- `grandfather/2`, `grandmother/2`;
- `grandson/2`, `granddaughter/2`;
- `great_grandfather/2`, `great_grandmother/2`;
- `great_grandson/2`, `great_granddaughter/2`;
- `uncle/2`, `aunt/2`;
- `nephew/2`, `niece/2`;
- `cousin/2`;
- `ancestor/2`, `descendant/2`.

Свойство:

- `spouse/2`;
- `svekor/2`, `svekrov/2`;
- `test/2`, `teshcha/2`;
- `zjat/2`, `snoha/2`;
- `dever/2`, `shurin/2`, `zolovka/2`;
- `svoyachenitsa/2`, `svoyak/2`;
- `svat/2`, `svatya/2`;
- `nevestka/2`.

Правила свойства проверяют пол всех ролей, поэтому симметричный `spouse/2`
не порождает ложных пар вроде «сестра жены — это золовка».

## Структура вывода

`make run` печатает полный отчёт в трёх разделах:

1. **Состав семьи** — мужчины, женщины и общее число людей.
2. **Первичные связи** — отцы, матери, родители, браки, супруги, сыновья,
   дочери, братья и сёстры.
3. **Вторичные связи** — производное кровное родство и свойство.

Раздел 1 печатается компактно, тремя строками. В разделах 2 и 3 каждая
связь занимает отдельную строку в формате `Отношение[Кто, Кому]`, например:

```text
Невестка[diana, anne]
Золовка[anne, diana]
```

Отношения идут по алфавиту, пары внутри отношения — тоже по алфавиту.
Симметричные пары (`Супруги`, `Брат/Сестра`, `Двоюродные`, `Свояк`,
`Сват`, `Сватья`) печатаются в каноническом виде без дублей `X-Y` и `Y-X`.
Пустые отношения не печатаются.

`nevestka/2` объединяет три смысла из `R.txt`: жена брата, жена сына для его
матери и жена одного брата по отношению к жене другого. Поэтому пары ятровок
могут появляться в обе стороны.

## Порядок аргументов

Порядок зафиксирован и един для всех правил:

```prolog
brother(X, Y)  % X — брат Y
svekor(S, N)   % S — свёкор N (отец мужа N)
test(T, Z)     % T — тесть Z (отец жены Z)
zjat(Z, T)     % Z — зять T (муж дочери T)
zolovka(Z, N)  % Z — золовка N (сестра мужа N)
nevestka(W, S) % W — невестка S (жена брата, жена сына, ятровка)
```

`spouse/2` симметричен: `spouse(X, Y)` и `spouse(Y, X)` истинны одновременно.
`married/2` хранит только один порядок.

## Структура проекта

```text
.
├── assets/
│   ├── data/                # Family.jpg, R.txt, royal.pro, ...
│   └── gprolog/             # локально собранный GNU Prolog
├── bin/                     # собранные bin/task1 и bin/audit
├── scripts/
│   ├── build_gprolog.sh
│   └── fetch_data.sh
├── src/
│   ├── family.pl            # факты о семье
│   ├── kinship.pl           # правила родства и свойства
│   └── main.pl              # полный отчёт о связях
├── tests/
│   ├── audit.pl
│   └── expected.txt
├── .env
├── .envrc
├── .gitignore
└── Makefile
```

## Сборка и запуск

```bash
direnv allow        # опционально
make build-gprolog  # скачать и собрать GNU Prolog 1.5.0
make fetch-data     # скачать данные с bkv.net.ru
make compile        # собрать bin/task1
make run            # напечатать полный отчёт о связях
make test           # сравнить вывод с tests/expected.txt
make audit          # проверить пол ролей и отсутствие ложных пар
```

## Примеры запросов

```prolog
?- parent(charles, william).
yes

?- brother(harry, william).
yes

?- grandfather(charles, george).
yes

?- uncle(harry, george).
yes

?- svekor(charles, catherine).
yes

?- test(michael_middleton, william).
yes

?- zjat(william, michael_middleton).
yes

?- snoha(catherine, charles).
yes

?- dever(harry, catherine).
yes

?- shurin(james_middleton, william).
yes

?- zolovka(anne, diana).
yes

?- zolovka(zara_phillips, autumn_phillips).
yes

?- nevestka(diana, anne).
yes

?- nevestka(sarah_ferguson, anne).
yes

?- nevestka(catherine, diana).
yes

?- nevestka(camilla, sarah_ferguson).
yes

?- svoyak(william, james_matthews).
yes

?- svat(michael_middleton, charles).
yes
```

## Источники данных

- `Family.jpg` — дерево британской королевской семьи и схема терминов свойства;
- `R.txt` — словарь родственных отношений;
- `royal.pro` — пример описания дерева;
- `pushkin-gen-7.jpg`, `i_003.png` — альтернативные деревья.

Все URL заданы в `.env`. Скачанные файлы и собранный GNU Prolog находятся в
`assets/` и не попадают в git.
