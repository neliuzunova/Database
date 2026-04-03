use movies;

SELECT *
FROM Movie;

SELECT studioName, title
FROM Movie;

SELECT title, length / 60.0 as hours
FROM Movie;

SELECT *
FROM Movie
WHERE studioName = 'Disney'
 AND year = 1990;

SELECT *
FROM Movie
WHERE title LIKE 'Star %_';

SELECT *
FROM MovieStar
WHERE birthdate > '1970-06-01';

SELECT name, year(birthdate)
FROM MovieStar
WHERE month(birthdate) = 7;

SELECT title, year, length
FROM Movie
WHERE length > 60
ORDER BY length DESC, title;

SELECT *
FROM MovieStar
ORDER BY month(birthdate);

--zadachi:
--1.1

select ADDRESS
from STUDIO
where NAME = 'MGM'

--1.2

select BIRTHDATE
from MOVIESTAR
where name = 'Sandra Bullock'

--1.3

select STARNAME
from STARSIN
where MOVIEYEAR = 1980 
and MOVIETITLE like '%Empire%'

--1.4

select name
from MOVIEEXEC
where NETWORTH > 10000000

--1.5

select name
from MOVIESTAR
where gender = 'M' or ADDRESS like '%Malibu%'

--2.1
use pc

select model, speed as Mhz, hd as GB
from pc
where price < 1200

--2.2

select model, price /1.1 as euro
from laptop
order by price 

--2.3

select model, hd, screen
from laptop
where price > 1000

--2.4

select *
from printer
where color = 'y'

--2.5

select model, speed, hd, price
from pc
where (cd = '12x' or cd = '16x') and price < 2000;

--2.6

select code, model, 
	speed + ram + 10 * screen as rating
from laptop
order by rating desc, code;

--3.1
use ships

select class, COUNTRY
from CLASSES
where NUMGUNS < 10;

--3.2

select name as shipName
from ships
where launched < 1918;

--3.3

select ship, battle
from OUTCOMES
where result = 'sunk';

--3.4

select name
from ships
where name = class

--3.5

select name
from ships
where name like 'R%'

--3.6

select name
from ships
where name like '% %'
	and name not like '% % %';