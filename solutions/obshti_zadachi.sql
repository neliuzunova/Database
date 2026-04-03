-- Общи задачи

/* Задачи:
Имената и годините на пускане на всички кораби, които имат същото име като
своя клас.
• Всички филми, чието заглавие съдържа едновременно думите 'Star' и 'Trek' (не
непременно в този ред). Резултатите да се подредят по година (първо най-новите
филми), а филмите от една и съща година - по азбучен ред.
• Заглавията и годините на филмите, в които са играли звезди, родени между
1.1.1970 и 1.7.1980.
• Имената на всички кораби, за които едновременно са изпълнени следните
условия: (1) участвали са в поне една битка и (2) имената им (на корабите)
започват с C или K.
• Всички държави, които имат потънали в битка кораби.
• Всички държави, които нямат нито един потънал кораб.
• (От държавен изпит) Имената на класовете, за които няма кораб, пуснат на вода
(launched) след 1921 г. Ако за класа няма пуснат никакъв кораб, той също трябва
да излезе в резултата.
• Името, държавата и калибъра (bore) на всички класове кораби с 6, 8 или 10
оръдия. Калибърът да се изведе в сантиметри (1 инч е приблизително 2.54 см).
• Държавите, които имат класове с различен калибър (напр. САЩ имат клас с 14
калибър и класове с 16 калибър, докато Великобритания има само класове с 15).
• Страните, които произвеждат кораби с най-голям брой оръдия (numguns).
• Компютрите, които са по-евтини от всеки лаптоп на същия производител.
• Компютрите, които са по-евтини от всеки лаптоп и принтер на същия
производител.
*/

--2
use movies

select *
from movie
where title like '%Star%' and title like '%Trek%' 
order by YEAR desc , title;

--3

select movietitle, movieyear
from starsin
join moviestar on starname = name
where birthdate > '1970-01-01' and birthdate < '1980-07-01';

--1
use ships;

select distinct name, launched
from classes
join ships on name = classes.class
where name = ships.class

--4

select ship
from OUTCOMES
where ship like 'C%' or ship like 'K%';

--5

select distinct country
from CLASSES
join ships on classes.class = ships.class
join OUTCOMES on ship = name
where result = 'sunk'

--6

select distinct country
from classes
where country not in (select distinct country
						from CLASSES
						join ships on classes.class = ships.class
						join OUTCOMES on ship = name
						where result = 'sunk' );

--7
select distinct classes.class, name
from CLASSES
left join ships on classes.CLASS = ships.class
where classes.class not in ( select distinct class
					 from ships
					 where launched >= 1921 )

--wrong
select distinct class, name
from ships
where class not in ( select distinct class
					 from ships
					 where launched >= 1921 )

--8

select class, country, bore * 2.54 as sm
from classes
where numguns in (6,8,10);

--9

select distinct c1.country
from classes c1
join classes c2 on c1.country = c2.country
where c1.bore != c2.bore

--10

select distinct country
from classes 
where numguns >= all ( select numguns
		  			   from classes )

--11?
use pc;

select *
from product p1
join pc on p1.model = pc.model
where price < all ( select price
					   from product p2
					   join laptop on laptop.model = p2.model
					   where p1.maker = p2.maker )


--12

select *
from pc
join product p on pc.model = p.model
where price < all (select price
					from laptop
					join product p1 on laptop.model=p1.model
					where p1.maker = p.maker)
	and price < all (select price
					from printer
					join product p1 on printer.model=p1.model
					where p1.maker = p.maker);
