use movies;

/* Агрегатни функции:
По даден списък от стойности 
изчисляват единична стойност
● Често използвани:
– COUNT
– SUM
– AVG
– MIN
– MAX
*/

--sredno aritmetichno
SELECT AVG(netWorth)
FROM MovieExec;

--broi redove
SELECT COUNT(*)
FROM StarsIn;

--DISTINCT – премахва повторенията
SELECT COUNT(DISTINCT starName)
FROM StarsIn;

-- slojni izrazi
SELECT MAX(Quantity * UnitPrice * (1 – Discount))
FROM "Order Details";

SELECT SUM(length)
FROM Movie
JOIN StarsIn
ON title = movietitle AND year = movieyear
WHERE starname = 'Harrison Ford';

SELECT studioName, SUM(length)
FROM Movie
GROUP BY studioName;

--or
select distinct studioname, (select sum(length)
							from movie
							where studioname = m.studioname)
from movie m;

SELECT YEAR(birthdate), COUNT(*)
FROM MovieStar
GROUP BY YEAR(birthdate);

SELECT YEAR(birthdate), gender, COUNT(*)
FROM MovieStar
GROUP BY YEAR(birthdate), gender;


SELECT *
FROM movie
WHERE length = (SELECT MAX(length) 
				 FROM movie);

/* ● Когато имаме GROUP BY, в SELECT 
може да използваме само:
– Колоните (изразите), по които групираме
– Агрегатни функции
– Изрази, комбиниращи горните две

● Правилото важи и за ORDER BY 
● Правилото важи и за HAVING
● HAVING се използва само с GROUP BY 

● Ред според синтаксиса
SELECT …
FROM …
… JOIN … ON ...
WHERE …
GROUP BY …
HAVING …
ORDER BY …
*/

select studioname, sum(length)
from movie
group by studioname;

SELECT studioName, SUM(length)
FROM Movie
GROUP BY studioName
HAVING COUNT(*) >= 2;


SELECT title AS movietitle
FROM movie
WHERE title LIKE 'Star %';


SELECT name, COUNT(starname) as moviesCount
FROM MovieStar
LEFT JOIN StarsIn ON name = starname
GROUP BY name;

SELECT AVG(moviescount)
FROM (SELECT COUNT(movietitle) AS moviescount
	  FROM MovieStar
	  LEFT JOIN StarsIn ON name = starname
	  GROUP BY name) stat;

--zadachi
/* 1. Напишете заявка, която извежда средната честота на процесорите на 
компютрите.
2. Напишете заявка, която за всеки производител извежда средния 
размер на екраните на неговите лаптопи.
3. Напишете заявка, която извежда средната честота на лаптопите с 
цена над 1000.
4. Напишете заявка, която извежда средната цена на компютрите, 
произведени от производител ‘A’.
5. Напишете заявка, която извежда средната цена на компютрите и 
лаптопите на производител ‘B’ (едно число).
6. Напишете заявка, която извежда средната цена на компютрите 
според различните им честоти на процесорите.
7. Напишете заявка, която извежда производителите, които са 
произвели поне по 3 различни модела компютъра.
8. Напишете заявка, която извежда производителите на компютрите с 
най-висока цена.
9. Напишете заявка, която извежда средната цена на компютрите за 
всяка честота, по-голяма от 800 MHz.
10. Напишете заявка, която извежда средния размер на диска на тези 
компютри, произведени от производители, които произвеждат и 
принтери.
11. Напишете заявка, която за всеки размер на лаптоп намира 
разликата в цената на най-скъпия и най-евтиния лаптоп със същия 
размер.
*/
--1.1
use pc;

select avg(speed)
from pc;

--1.2

select maker , avg(screen)
from product
join laptop on product.model = laptop.model
group by maker;

--1.3

select avg(speed)
from laptop
where price > 1000;

--1.4

select avg(price)
from product
join pc on pc.model = product.model
where maker = 'A';

--1.5

select avg(price)
from (select price
	  from product
	  join pc on pc.model = product.model
	  where maker = 'B'

	  union all

	  select price
	  from product
	  join laptop on laptop.model = product.model
	  where maker = 'B') as prises;

--1.6

select speed, avg(price)
from pc
group by speed;

--1.7

select maker
from product
where type = 'PC'
GROUP BY maker
HAVING COUNT(*) >= 3;


--1.8

select maker
from product
join pc on pc.model = product.model
where price = ( select Max(price)
				from pc );

--1.9

select speed, avg(price)
from pc
where speed > 800
group by speed

--1.10

select avg(hd)
from pc
join product on product.model = pc.model
where maker in ( select distinct maker
				 from product
				 where type = 'printer');

--1.11

select screen, max(price) - min(price)
from laptop
group by screen;


/*1. Напишете заявка, която извежда броя на 
класовете кораби.
2. Напишете заявка, която извежда средния 
брой на оръдията (numguns) за всички 
кораби, пуснати на вода (т.е. изброени са в 
таблицата Ships).
3. Напишете заявка, която извежда за всеки 
клас първата и последната година, в която 
кораб от съответния клас е пуснат на вода.
4. Напишете заявка, която за всеки клас 
извежда броя на корабите, потънали в 
битка.
5. Напишете заявка, която за всеки клас с 
над 4 пуснати на вода кораба извежда 
броя на корабите, потънали в битка.
6. Напишете заявка, която извежда средното 
тегло на корабите (displacement) за всяка 
страна. 
*/

--2.1
use ships;

select count(class)
from classes

--2.2

select avg(numguns)
from ships
join classes on classes.class = name

--2.3

select class, min(launched), max (launched)
from ships
group by class

--2.4

select class, count(*)
from ships
join outcomes on ship = name
where result = 'sunk'
group by class;

--2.5

select class, count(*)
from ships
join outcomes on name = ship
where class in (select class 
				from ships
				group by class
				having count(*) > 4)
				and result = 'sunk'
group by class

--2.6

select country, avg(displacement)
from classes
group by country;

/* ● За всеки актьор/актриса изведете броя на различните студиа, с които са записвали филми. 
Включете и тези, за които няма информация в кои филми са играли.
● Изведете имената на актьорите, участвали в поне 3 филма след 1990 г.
● Да се изведат различните модели компютри, подредени по цена на най-скъпия конкретен 
компютър от даден модел.
● Намерете броя на потъналите американски кораби за всяка проведена битка с поне един 
потънал американски кораб.
● Битките, в които са участвали поне 3 кораба на една и съща страна.
● Имената на класовете, за които няма кораб, пуснат на вода след 1921 г., но имат пуснат 
поне един кораб.
● (*) За всеки кораб броя на битките, в които е бил увреден (result = ‘damaged’). Ако корабът 
не е участвал в битки или пък никога не е бил увреждан, в резултата да се вписва 0.
● (*) Намерете за всеки клас с поне 3 кораба броя на корабите от този клас, които са 
победили в битка (result = 'ok')
● За всяка битка да се изведе името на битката, годината на битката и броят на потъналите 
кораби, броят на повредените кораби и броят на корабите без промяна.
● (*) Намерете имената на битките, в които са участвали поне 3 кораба с под 9 оръдия и от 
тях поне два са с резултат ‘ok’. */

--3.1
use movies;

--wrong
select starname, count(distinct studioname)
from starsin
join movie on MOVIETITLE = title and MOVIEYEAR = year
group by starname;

--right
select name, count(distinct studioname)
from moviestar
left join starsin on name = starname
left join movie on MOVIETITLE = title and MOVIEYEAR = year
group by name;

--more

select starname, count(distinct studioname)
from movie
join starsin on movietitle=title and movieyear=year
right join moviestar on name = starname
group by starname;

--3.2

select starname
from starsin
where MOVIEYEAR > 1990
group by starname
having count(*) >= 3;

--3.3
use pc;

select model
from pc
group by model
order by max(price);

--3.4
use ships;

select battle, count(*)
from outcomes
join ships on name = ship
join classes on ships.class = classes.class
where result = 'sunk' and COUNTRY = 'USA' 
group by battle;

--3.5

select distinct battle
from outcomes
join ships on name = ship
join classes on ships.class = classes.class
group by battle, country
having count (*) >= 3;

--3.6

select distinct class
from ships
where class not in ( select distinct class
					 from ships
					 where launched > 1921 );

--or
SELECT class 
FROM ships
GROUP BY class 
HAVING MAX(launched) <= 1921;

--3.7
--greshno
select ship, count(*)
from ships
left join outcomes on ship = name
where result = 'damaged' or result is NULL
group by ship

--true
select name, count(battle)
from ships
left join outcomes on name = ship and result = 'damaged'
group by name;

--3.8

select class, count(distinct ship)
from ships
left join outcomes on name = ship and result = 'ok'
group by class
having count(distinct name) >= 3;

--3.9

select name, year(date)as year, result, count(*)
from battles
left join outcomes on battle = name
group by name, date, result ;

select name, year(date)as year, sum(CASE result WHEN 'sunk' THEN 1 ELSE 0 END) as sunk,
	sum(CASE result WHEN 'damaged' THEN 1 ELSE 0 END) as damaged, sum(CASE result WHEN 'ok' THEN 1 ELSE 0 END) as ok
from battles
left join outcomes on battle = name
group by name, date, result ;

--3.10

select BATTLE
from outcomes
join ships on name = ship
join classes on classes.class = ships.class
where numguns < 9 
group by battle
having count (distinct name) >= 3 and sum(CASE result WHEN 'ok' THEN 1 ELSE 0 END)>=2;
