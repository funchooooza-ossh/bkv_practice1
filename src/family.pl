% Факты о британской королевской семье.
% Источник: Family.jpg и пример royal.pro из каталога PROLOG/.
% Имена приведены к атомам в нижнем регистре, чтобы их можно было
% использовать в запросах без кавычек.
%
% Важно: GNU Prolog требует, чтобы предложения одного предиката
% шли непрерывно. Поэтому father/2 и mother/2 собраны в отдельные блоки.

man(philip).
man(charles).
man(william).
man(harry).
man(george).
man(louis).
man(archie).
man(andrew).
man(edward).
man(james_wessex).
man(peter_phillips).
man(mark_phillips).
man(timothy_laurence).
man(mike_tindall).
man(michael_middleton).
man(james_middleton).
man(james_matthews).
man(arthur_matthews).

woman(elizabeth_ii).
woman(diana).
woman(camilla).
woman(anne).
woman(catherine).
woman(meghan).
woman(charlotte).
woman(lilibet).
woman(savannah_phillips).
woman(isla_phillips).
woman(zara_phillips).
woman(mia_tindall).
woman(lena_tindall).
woman(beatrice).
woman(eugenie).
woman(louise_windsor).
woman(sarah_ferguson).
woman(sophie).
woman(carole_middleton).
woman(pippa_middleton).
woman(autumn_phillips).

father(philip, charles).
father(philip, anne).
father(philip, andrew).
father(philip, edward).
father(charles, william).
father(charles, harry).
father(william, george).
father(william, charlotte).
father(william, louis).
father(harry, archie).
father(harry, lilibet).
father(mark_phillips, peter_phillips).
father(mark_phillips, zara_phillips).
father(andrew, beatrice).
father(andrew, eugenie).
father(edward, louise_windsor).
father(edward, james_wessex).
father(peter_phillips, savannah_phillips).
father(peter_phillips, isla_phillips).
father(mike_tindall, mia_tindall).
father(mike_tindall, lena_tindall).
father(michael_middleton, catherine).
father(michael_middleton, pippa_middleton).
father(michael_middleton, james_middleton).
father(james_matthews, arthur_matthews).

mother(elizabeth_ii, charles).
mother(elizabeth_ii, anne).
mother(elizabeth_ii, andrew).
mother(elizabeth_ii, edward).
mother(diana, william).
mother(diana, harry).
mother(catherine, george).
mother(catherine, charlotte).
mother(catherine, louis).
mother(meghan, archie).
mother(meghan, lilibet).
mother(anne, peter_phillips).
mother(anne, zara_phillips).
mother(sarah_ferguson, beatrice).
mother(sarah_ferguson, eugenie).
mother(sophie, louise_windsor).
mother(sophie, james_wessex).
mother(autumn_phillips, savannah_phillips).
mother(autumn_phillips, isla_phillips).
mother(zara_phillips, mia_tindall).
mother(zara_phillips, lena_tindall).
mother(carole_middleton, catherine).
mother(carole_middleton, pippa_middleton).
mother(carole_middleton, james_middleton).
mother(pippa_middleton, arthur_matthews).

% Браки. Для свойства достаточно факта married/2;
% spouse/2 в kinship.pl делает отношение симметричным.
married(philip, elizabeth_ii).
married(charles, diana).
married(charles, camilla).
married(anne, mark_phillips).
married(anne, timothy_laurence).
married(andrew, sarah_ferguson).
married(edward, sophie).
married(william, catherine).
married(harry, meghan).
married(peter_phillips, autumn_phillips).
married(zara_phillips, mike_tindall).
married(michael_middleton, carole_middleton).
married(pippa_middleton, james_matthews).
