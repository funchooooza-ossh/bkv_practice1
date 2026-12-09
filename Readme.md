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
- `svat/2`, `svatya/2`.

## Порядок аргументов

Порядок зафиксирован и един для всех правил:

```prolog
brother(X, Y)  % X — брат Y
svekor(S, N)   % S — свёкор N (отец мужа N)
test(T, Z)     % T — тесть Z (отец жены Z)
zjat(Z, T)     % Z — зять T (муж дочери T)
```

`spouse/2` симметричен: `spouse(X, Y)` и `spouse(Y, X)` истинны одновременно.
`married/2` хранит только один порядок.

## Структура проекта

```text
.
├── assets/
│   ├── data/                # Family.jpg, R.txt, royal.pro, ...
│   └── gprolog/             # локально собранный GNU Prolog
├── bin/                     # собранный bin/task1
├── scripts/
│   ├── build_gprolog.sh
│   └── fetch_data.sh
├── src/
│   ├── family.pl            # факты о семье
│   ├── kinship.pl           # правила родства и свойства
│   └── main.pl              # демонстрационные запросы
├── tests/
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
make run            # выполнить демонстрационные запросы
make test           # сравнить вывод с tests/expected.txt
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
