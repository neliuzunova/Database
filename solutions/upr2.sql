use movies;

SELECT * FROM Movie; -- 10 реда
SELECT * FROM Studio; -- 5 реда

SELECT title, year, studioname, address
FROM Movie, Studio -- 50 реда
WHERE studioname = name AND incolor = 'y';

SELECT title, year, studioname, address
FROM movie
JOIN studio ON studioname = name
WHERE incolor = 'y';

use pc

SELECT maker, Laptop.model, price
FROM Laptop
JOIN Product 
 ON Laptop.model = Product.model
WHERE screen = 15;

SELECT m1.title, m1.length
FROM Movie m1, Movie m2
WHERE m2.title = 'Star Wars'
 AND m1.length > m2.length;


SELECT name, title
FROM MovieStar
JOIN StarsIn ON name = starname
JOIN Movie ON movietitle = title AND movieyear = year
WHERE gender = 'F' and studioname = 'MGM';

--обединение
(SELECT title, year
FROM Movie
WHERE incolor = 'y')
UNION
(SELECT movietitle, movieyear
FROM StarsIn
WHERE starname = 'Harrison Ford');

--сечение
(SELECT name, address
FROM MovieStar
WHERE gender = 'F')
INTERSECT
(SELECT name, address
FROM MovieExec
WHERE networth > 10000000);

-- Разлика - EXCEPT
(SELECT name, address
FROM MovieStar)
EXCEPT
(SELECT name, address
FROM MovieExec)
ORDER BY address;

use ships

SELECT DISTINCT battle
FROM Outcomes
WHERE result = 'sunk';

use pc;

-- Всички процесори,
-- които се срещат както в
-- PC-тата, така и в лаптопите.
-- Първо да се изведат процесорите
-- с най-висока честота:
select speed
from pc
intersect
select speed
from laptop
order by speed desc;
-- order by не е към втората заявка, а към целия резултат

--задачи
/* 1. Напишете заявка, 
която извежда имената 
на актрисите, 
участвали в Terms of 
Endearment.
2. Напишете заявка, 
която извежда имената 
на филмовите звезди, 
участвали във филми 
на студио MGM през 
1995 г. */
--1.1
use movies

select name
from STARSIN, MOVIESTAR
where MOVIETITLE = 'Terms of Endearment' and STARNAME = name and gender = 'F';

select name
from STARSIN
join MOVIESTAR on moviestar.NAME = starsin.STARNAME
where MOVIETITLE = 'Terms of Endearment' and gender = 'F';

--1.2

select distinct starname
from STARSIN
join movie on title = MOVIETITLE and MOVIEYEAR = year
where STUDIONAME = 'MGM' and year = 1995;

/* 1. Напишете заявка, която извежда производителя и 
честотата на процесора на лаптопите с размер на 
харддиска поне 9 GB.
2. Напишете заявка, която извежда номер на модел 
и цена на всички продукти, произведени от 
производител с име ‘B’. Сортирайте резултата 
така, че първо да се изведат най-скъпите 
продукти.
3. Напишете заявка, която извежда размерите на 
тези харддискове, които се предлагат в поне два 
компютъра.
4. Напишете заявка, която извежда всички двойки 
модели на компютри, които имат еднаква честота 
на процесора и памет. Двойките трябва да се 
показват само по веднъж, например ако вече е 
изведена двойката (i, j), не трябва да се извежда 
(j, i)
5. Напишете заявка, която извежда производителите 
на поне два различни компютъра с честота на 
процесора поне 1000 MHz.
*/
--2.1
use pc

select maker, speed
from laptop
join product on product.model = laptop.model
where hd > 8

--2.2

select p.model, price
from product p
join pc on pc.model = p.model
where maker = 'B'

union

select p.model, price
from product p
join laptop on laptop.model= p.model
where maker = 'B'

union

select p.model, price
from product p
join printer on printer.model= p.model
where maker = 'B'

order by price desc;

--2.3

select distinct p1.hd
from pc p1
join pc p2 on p1.hd = p2.hd
where p1.code != p2.code

--2.4

select distinct p1.model, p2.model
from pc p1
join pc p2 on p1.speed = p2.speed and p1.ram = p2.ram
where p1.model < p2.model

--2.5?

select distinct maker
from pc
join product on pc.model = product.model
where speed > 500

select *
from pc p1
join pc p2 on p1.model = p2.model and p1.code = p2.code
join product on p1.model = product.model
where p1.speed >500

/* 1. Напишете заявка, която извежда името 
на корабите, по-тежки (displacement) от 
35000.
2. Напишете заявка, която извежда 
имената, водоизместимостта и броя 
оръдия на всички кораби, участвали в 
битката при Guadalcanal.
3. Напишете заявка, която извежда 
имената на тези държави, които имат 
класове кораби от тип ‘bb’ и ‘bc’ 
едновременно.
4. Напишете заявка, която извежда 
имената на тези кораби, които са били 
повредени в една битка, но по-късно са 
участвали в друга битка. */

--3.1
use ships

select name
from CLASSES
join ships on classes.CLASS = name
where DISPLACEMENT > 35000

--3.2

select name, displacement, numguns
from outcomes 
join ships on name = ship 
join CLASSES on ships.class = CLASSES.class
where battle = 'Guadalcanal'

--3.3

select distinct c1.COUNTRY
from classes c1
join classes c2 on c1.COUNTRY = c2.COUNTRY
where c1.type = 'bb' and c2.type = 'bc';

--
select country
from classes
where type = 'bb'

intersect

select country
from classes
where type = 'bc';

--3.4

select distinct o1.ship
from outcomes o1 
join battles b1 on o1.battle = b1.name
join outcomes o2 on o1.ship = o2.ship
join battles b2 on o2.battle = b2.name
where o1.result = 'damaged' and b1.date < b2.date;



select *
from ships

select *
from outcomes

select *
from classes

select *
from BATTLES

