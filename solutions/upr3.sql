use movies

SELECT title
FROM movie
WHERE length > (SELECT length
				FROM movie
				WHERE title = 'Star Wars');

/*
● s IN (L) – Връща стойност TRUE, ако s е сред 
елементите на списъка L
● s NOT IN (L) - Връща стойност TRUE, ако s НЕ 
е сред елементите на списъка L
● s > ALL(L) - Връща стойност TRUE, ако s е поголям от всички елементи на списъка L
● s > ANY(L) - Връща стойност TRUE, ако s е поголям от поне един от елементите на списъка L
*/

SELECT *
FROM Movie
WHERE year IN (1980, 1985, 1990);

SELECT *
FROM StarsIn
WHERE starname IN (SELECT name
					FROM MovieStar
					WHERE gender = 'F');

SELECT StarsIn.*
FROM StarsIn
JOIN MovieStar ON starname = name
WHERE gender = 'F';

use pc;
-- всички принтери с най-висока цена
select *
from printer
where price >= all (select price from printer);

-- точно един принтер с най-висока цена
select top 1 *		-- TOP се пише в T-SQL (на Microsoft), в други СУБД е друго
from printer
order by price desc;

-- понеже сортирането е бавно, вторият пример може да се запише така:
select top 1 *
from printer
where price >= all (select price from printer);

use ships;
-- Класовете, за които поне един от корабите им е потънал в битка
select distinct class
from ships
where name in  (select ship 
				from outcomes
				where result = 'sunk');

-- всички класове, за които няма потънал кораб (има класове, които нямат кораби)
-- грешно решение: result != 'sunk'
select class
from classes
where class not in  -- copy-paste на цялата горна заявка
				(select distinct class
				from ships
				where name in  (select ship 
								from outcomes
								where result = 'sunk'))

use movies

SELECT movietitle, starname, birthdate
FROM StarsIn, (SELECT name, birthdate
				FROM MovieStar
				WHERE gender = 'F') Actresses --ime na novata tablica
WHERE starname = name;

/* ● Да се напише заявка, която извежда тези заглавия на 
филми, които са използвани в поне два филма (от 
различни години, напр. King Kong от 1933 и от 2005):
● Примерно решение:*/
SELECT DISTINCT title
FROM Movie M
WHERE year < ANY (SELECT year
					FROM Movie 
					WHERE title = M.title);

/* Да се изведат имената на всички филмови звезди, които са играли във филм 
след навършване на 40-годишна възраст
*/
SELECT name
FROM MovieStar
WHERE EXISTS (SELECT 1 
				FROM StarsIn 
				WHERE MovieStar.name = starname
				 AND movieyear >= 
				 YEAR(MovieStar.birthdate) + 40);

SELECT DISTINCT name
FROM MovieStar
JOIN StarsIn ON name = starname
WHERE movieyear >= YEAR(birthdate) + 40;

--задачи
/* 1. Напишете заявка, която 
извежда имената на 
актрисите, които са 
също и продуценти с 
нетна стойност, поголяма от 10 милиона.
2. Напишете заявка, която 
извежда имената на 
тези филмови звезди, 
които не са продуценти. */

--1.2
use movies

select name
from MOVIEEXEC
where NETWORTH > 10000000 and name in (select name
									   from moviestar 
									   where gender = 'F');

(select name
from moviestar
where gender = 'F')
intersect
(select name
from movieexec
where networth > 10000000);

--1.2

select name
from moviestar
where name not in (select name
				   from MOVIEEXEC );

/*1. Напишете заявка, която извежда 
производителите на персонални компютри с 
честота на процесора поне 500 MHz.
2. Напишете заявка, която извежда лаптопите, 
чиято честота на CPU е по-ниска от 
честотата на който и да е персонален 
компютър.
3. Напишете заявка, която извежда модела на 
продукта (PC, лаптоп или принтер) с найвисока цена.
4. Напишете заявка, която извежда 
производителите на цветните принтери с 
най-ниска цена.
5. Напишете заявка, която извежда 
производителите на тези персонални 
компютри с най-малко RAM памет, които 
имат най-бързи процесори. */

--2.1
use pc

select distinct maker
from product 
where model in (select model
				from pc
				where speed >= 500 );

--2.2

select *
from laptop
where speed < any (select speed
					from pc );

--2.3

select distinct model
from ( select model, price
		from pc
		union select model, price
		from laptop
		union select model, price
		from printer ) AllProducts
where price >= all ( select price
		from pc
		union select price
		from laptop
		union select price
		from printer )

--2.4

select maker
from product
where model in ( select model
				 from printer
				 where color = 'y' and price <= all ( select price
														from printer
														where color = 'y'));

--2.5

select maker
from product 
where model in ( select model
				 from pc
				 where ram <= all ( select ram
									from pc ) 
				 intersect
				 select model
				 from pc
				 where speed >= all ( select speed
									from pc
									where ram <= all ( select ram
														from pc ) ) )

select distinct maker
from product
where model in (select model
				from pc
				where ram <= all (select ram from pc)
					and speed >= all (select speed
										from pc
										where ram <= all (select ram from pc)));

select distinct maker
from product
where model in (select model
				from pc p1
				where ram <= all (select ram from pc)
					and speed >= all (select speed 
									from pc p2
									where p1.ram = p2.ram));

/* 1. Напишете заявка, която извежда 
страните, чиито класове кораби са с 
най-голям брой оръдия.
2. Напишете заявка, която извежда 
имената на корабите с 16-инчови 
оръдия (bore).
3. Напишете заявка, която извежда 
имената на битките, в които са 
участвали кораби от клас ‘Kongo’.
4. Напишете заявка, която извежда 
имената на корабите, чиито брой 
оръдия е най-голям в сравнение с 
корабите със същия калибър оръдия 
(bore).*/

--3.1
use ships;

select distinct country
from classes
where numguns >= all (select numguns
					  from classes );

--3.2

select distinct name
from ships
where class in (select class
				from CLASSES
				where bore = 16 );

--3.3

select battle
from outcomes
where ship in ( select name
				from ships
				where class = 'Kongo' );

--3.4

select name
from ships s
join classes c on s.class = c.class
where numguns >= all (select numguns
					from classes c2
					where c2.bore = c.bore);
