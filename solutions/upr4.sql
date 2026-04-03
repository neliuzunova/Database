--4.1 part
use movies;

select *
from MOVIE

select *
from MovieExec m1, Movie m2
where m1.CERT#=m2.PRODUCERC#

select *
from MovieExec m1 JOIN Movie m2
ON m1.CERT#=m2.PRODUCERC#

select *
from MovieExec CROSS JOIN Movie

select *
from MovieExec m1 inner JOIN Movie m2
ON m1.CERT#=m2.PRODUCERC#

select *
from MovieExec m1 LEFT outer JOIN Movie m2
ON m1.CERT#=m2.PRODUCERC#

select *
from MovieExec m1 RIGHT outer JOIN Movie m2
ON m1.CERT#=m2.PRODUCERC#

select *
from MovieExec m1 FULL outer JOIN Movie m2
ON m1.CERT#=m2.PRODUCERC#

--4.2 part
use movies;

SELECT ms.name, me.name, ms.birthdate, me.networth
FROM moviestar ms
FULL JOIN movieexec me ON ms.name = me.name;

SELECT COALESCE(ms.name, me.name) AS name,
 ms.birthdate, me.networth
FROM moviestar ms
FULL JOIN movieexec me ON ms.name = me.name;


use ships;

select country, name
from classes
join ships on classes.class = ships.class
left join outcomes on name = ship
where outcomes.ship is null;

select country, name
from outcomes
right join ships on ship = name
join classes on classes.class = ships.class
where outcomes.ship is null;


select distinct classes.class, battle
from outcomes
join ships on ship = name
right join classes 
 on ships.class = classes.class
where country = 'Gt.Britain';

--става грешка ако обърнем реда на заявката
select distinct classes.class, 
battle
from classes
left join ships 
 on classes.class = ships.class
join outcomes on name = ship
where country = 'Gt.Britain';

select distinct classes.class, battle
from classes
left join ships 
 on classes.class = ships.class
LEFT join outcomes on ship = name
where country = 'Gt.Britain';

select distinct classes.class, battle
from classes
left join (select *
 from ships
 join outcomes on ship = name) t 
 on classes.class = t.class
where country = 'Gt.Britain';


select classes.class, country, name
from classes
join ships on classes.class = ships.class
where launched = 1916;

select classes.class, country, name
from classes
join ships on classes.class = ships.class 
 and launched = 1916;


select classes.class, country, name
from classes
left join ships 
 on classes.class = ships.class
where launched = 1916;


select classes.class, country, name
from classes
left join ships 
on classes.class = ships.class and launched = 1916;

/*
Изводи:
Когато в една заявка има повече от един оператор JOIN и поне 
един от тях е OUTER JOIN, редът на прилагането им има значение
● Ако са само INNER JOIN – няма

При OUTER JOIN има разлика дали дадено 
условие ще бъде в ON или в WHERE
● При INNER JOIN няма, понеже се свежда до 
подмножество на декартово произведение
● При LEFT JOIN ползваме
– ON, ако имаме условие за дясната таблица
– WHERE, ако имаме условие за лявата, напр. 
класове, започващи с "X"

zadachi:
1. Напишете заявка, която за всеки филм, 
по-дълъг от 120 минути, извежда 
заглавие, година, име и адрес на студио.
2. Напишете заявка, която извежда името 
на студиото и имената на актьорите, 
участвали във филми, произведени от 
това студио, подредени по име на студио.
3. Напишете заявка, която извежда имената 
на продуцентите на филмите, в които е 
играл Harrison Ford.
4. Напишете заявка, която извежда имената 
на актрисите, играли във филми на MGM.
5. Напишете заявка, която извежда името 
на продуцента и имената на филмите, 
продуцирани от продуцента на ‘Star Star 
Wars’.
6. Напишете заявка, която извежда имената 
на актьорите, които не са участвали в 
нито един филм. 
*/

--1.1
use movies;

select title, year, STUDIONAME, ADDRESS, LENGTH
from movie 
left join studio on STUDIONAME = name 
where LENGTH > 120;

--1.2
select distinct studioname, starname
from movie
join starsin on title=MOVIETITLE and year = movieyear
order by STUDIONAME;

--1.3
select distinct name
from movie
join STARSIN on title = MOVIETITLE
join MOVIEEXEC on PRODUCERC# = CERT#
where STARNAME = 'Harrison Ford';

--1.4
select STARNAME
from movie
join STARSIN on title = MOVIETITLE
join moviestar on name = starname
where STUDIONAME = 'MGM' and gender = 'F'

--1.5
select title, name
from movie
join MOVIEEXEC on PRODUCERC# = CERT#
where PRODUCERC# in (select PRODUCERC#
					 from movie
					 where title = 'Star Wars')

--1.6

select name
from moviestar
where name not in ( select starname from starsin)

--or
select name
from moviestar
left join starsin on name = starname
where starname is null;

/* 1. Напишете заявка, 
която извежда 
производител, модел 
и тип на продукт за 
тези производители, 
за които съответният 
продукт не се продава 
(няма го в таблиците 
PC, Laptop или 
Printer). */

--2.1
use pc;

select product.*
from product 
where model not in ( select model
					 from laptop
					 union
					 select model
					 from pc
					 union
					 select model
					 from printer)

--or
select maker, model, type
from product
where model not in (select model from pc)
	and model not in (select model from laptop)
	and model not in (select model from printer);

/* 1. Напишете заявка, която 
за всеки кораб извежда 
името му, държавата, 
броя оръдия и годината 
на пускане (launched).
2. Напишете заявка, която 
извежда имената на 
корабите, участвали в 
битка от 1942 г. */

--3.1
use ships;

select name, country, numguns, LAUNCHED
from CLASSES
join ships on ships.class = classes.class

--3.2
select ship
from OUTCOMES
join battles on battles.name = BATTLE
where year(date) = 1942