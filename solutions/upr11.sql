/*
Команди за създаване и изтриване на индекс
CREATE [UNIQUE] [CLUSTERED | NONCLUSTERED] INDEX <indexName> 
ON <tableName> (<columnList>)
DROP INDEX <indexName> ON <tableName>

CREATE [UNIQUE]
 [CLUSTERED | NONCLUSTERED]
INDEX index_name
ON table(column[, column…]);
● DROP INDEX table.index_name;
● DROP INDEX index_name ON table;

Изгледи:

CREATE VIEW view_name [(alias[,alias]…)]
AS
 subquery
[WITH CHECK OPTION];
*/

use ships;

CREATE VIEW v_USA_classes
AS
 SELECT *
 FROM classes
 WHERE country = 'USA';

 select *
 from v_USA_classes;

CREATE VIEW v_Country_AvgGuns
AS
 SELECT country, AVG(numGuns) AS average_Guns
 FROM classes
 GROUP BY country;

--or
CREATE VIEW v_Country_AvgGuns(country, average_Guns)
AS
 SELECT country, AVG(numGuns)
 FROM classes
 GROUP BY country;

 select *
 from v_Country_AvgGuns;

 /*
 ● Изтриване:
DROP VIEW view_name;

● Промяна: DROP + CREATE или
ALTER VIEW view_name [(alias[,alias]…)]
AS
 subquery
[WITH CHECK OPTION];

● Промените се прилагат в 
базовите таблици
– UPDATE променя 
съответните клетки
– DELETE изтрива 
съответните редове
– INSERT добавя нови 
редове

WITH CHECK OPTION
● Предотвратява добавянето на редове, които няма да бъдат 
“виждани” от изгледа
– Аналогично и за UPDATE

Изглед с всички американски класове кораби, този път с проверка
*/

CREATE VIEW v_USA_classes_chk
AS
 SELECT *
 FROM classes
 WHERE country = 'USA'
WITH CHECK OPTION;

INSERT INTO v_USA_classes_chk(class,type,country)
VALUES ('Australia', 'bb', 'Australia');

 select *
 from v_USA_classes_chk;

 /* заявката на изгледа не може да 
съдържа:
– UNION, INTERSECT, EXCEPT, UNION ALL
– GROUP BY, агрегатни функции
– DISTINCT
– Колони, дефинирани чрез израз
*/

 --zadachi
 /* 1. Създайте изглед, който 
извежда имената и 
рождените дати на всички 
актриси.
2. Създайте изглед, който за 
всяка филмова звезда 
извежда броя на филмите, 
в които се е снимала. Ако 
за дадена звезда не знаем 
какви филми има, за нея да 
се изведе 0.
3. Въпрос: горните изгледи 
позволяват ли 
модификации?
*/
 --1.1
 use movies;

 create view actors
 as select name, birthdate
    from moviestar;

select *
from actors;

--1.2

create view actors_in_movies
as
	select name, count(movietitle) as title
	from moviestar
	left join starsin on name = starname
	group by name;

select *
from actors_in_movies

/* 1. Създайте изглед, който 
показва кодовете, моделите 
и цените на всички лаптопи, 
PC-та и принтери. Не 
премахвайте повторенията.
2. Променете изгледа, като 
добавите и колона type (PC, 
Laptop, Printer)
3. Променете изгледа, като 
добавите и колона speed, 
която е NULL за принтерите
*/
--2.1
use pc;

create view v_all_products
as 
	select code, model, price
	from pc
	union all
	select code, model, price
	from laptop
	union all
	select code, model, price
	from printer;

select *
from v_all_products;

--2.2, 2.3

ALTER VIEW v_all_products;
AS
	select code, model, price, speed, 'PC' as type
	from pc
	union all
	select code, model, price, speed, 'Laptop'
	from laptop
	union all
	select code, model, price, null, 'Printer'
	from printer;

/* 1. Дефинирайте изглед BritishShips, който извежда за всеки 
британски кораб неговия клас, тип, брой оръдия, калибър, 
водоизместимост и годината, в която е пуснат на вода.
2. Напишете заявка, която използва изгледа от предната 
задача, за да покаже броя оръдия и водоизместимост на 
британските бойни кораби (type = 'BB'), пуснати на вода 
преди 1919.
3. Напишете съответната SQL заявка, реализираща задача 2, 
но без да използвате изглед.
4. Средната стойност на displacement за най-тежките класове 
кораби от всяка страна.
5. Създайте изглед за всички потънали кораби по битки.
6. Въведете кораба California като потънал в битката при 
Guadalcanal чрез изгледа от задача 5. За целта задайте 
подходяща стойност по премълчаване на колоната result от 
таблицата Outcomes.
7. Създайте изглед за всички класове с поне 9 оръдия. 
Използвайте WITH CHECK OPTION. Опитайте се да 
промените през изгледа броя оръдия на класа Iowa 
последователно на 15 и на 5.
8. Променете изгледа от задача 7, така че броят оръдия да 
може да се променя без ограничения.
9. Създайте изглед с имената на битките, в които са участвали 
поне 3 кораба с под 9 оръдия и от тях поне един е бил 
увреден.
*/
--3.1
use ships;

create view BritishShips
as
	select distinct classes.class, type, numguns, bore, displacement, launched
	from classes
	join ships on ships.class = classes.class
	where country = 'Gt.Britain'

--3.2

select class, numguns, displacement
from BritishShips
where type = 'bb' and launched < 1919

--3.3

select distinct classes.class, numguns, displacement
from classes
join ships on ships.class = classes.class
where country = 'Gt.Britain' and type = 'bb' and launched < 1919

--3.4?

select country, class, avg(displacement)
from classes
where displacement in (select max(displacement) from classes group by country)
group by country, class

select *
from classes c1
join classes c2 on c1.country = c2.country
where c1.displacement >= c2.displacement

select * from classes

--3.5

create view SunkShips
as
	select battle, ship
	from outcomes
	where result = 'sunk';

select * from SunkShips;

--3.6

insert into SunkShips (battle, ship)
values ('Guadalcanal', 'California');

select * from outcomes where result is null;

--3.7

create view ClassesWithAtLeast9Guns
as
	select *
	from classes
	where numguns >= 9
WITH CHECK OPTION;

select * from ClassesWithAtLeast9Guns;

update ClassesWithAtLeast9Guns
set numguns = 5
where class = 'Iowa'

--3.8

drop view ClassesWithAtLeast9Guns;

create view ClassesWithAtLeast9Guns
as
	select *
	from classes
	where numguns >= 9;

select * from ClassesWithAtLeast9Guns;

update ClassesWithAtLeast9Guns
set numguns = 5
where class = 'Iowa';

--3.9?

create view new
as
	select battle
	from outcomes
	join ships on name = ship
	where class in ( select class
					from classes
					where numguns >= 9)
	group by battle
	having count(*) >= 3 and sum(case result when 'damaged' then 1 else 0 end) >= 1;


/*
Команди за създаване и изтриване на индекс
CREATE [UNIQUE] [CLUSTERED | NONCLUSTERED] INDEX <indexName> 
ON <tableName> (<columnList>)
DROP INDEX <indexName> ON <tableName>*/