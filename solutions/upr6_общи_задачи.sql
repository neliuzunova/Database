/*
Общи задачи върху SQL
1. Без повторение заглавията и годините на всички филми, заснети преди 1982, в които е играл 
поне един актьор (актриса), чието име не съдържа нито буквата 'k', нито 'b'. Първо да се изведат 
най-старите филми.
2. Заглавията и дължините в часове (length е в минути) на всички филми, които са от същата 
година, от която е и филмът Terms of Endearment, но дължината им е по-малка или неизвестна.
3. Имената на всички продуценти, които са и филмови звезди и са играли в поне един филм 
преди 1980 г. и поне един след 1985 г.
4. Всички черно-бели филми, записани преди най-стария цветен филм (InColor='y'/'n') на същото 
студио.
5. Имената и адресите на студиата, които са работили с по-малко от 5 различни филмови звезди1. 
Студиа, за които няма посочени филми или има, но не се знае кои актьори са играли в тях, също 
да бъдат изведени. Първо да се изведат студиата, работили с най-много звезди.
1напр. ако студиото има два филма, като в първия са играли A, B и C, а във втория - C, D и Е, то 
студиото е работило с 5 звезди общо
6. За всеки кораб, който е от клас с име, несъдържащо буквите i и k, да се изведе името
на кораба и през коя година е пуснат на вода (launched). Резултатът да бъде сортиран
така, че първо да се извеждат най-скоро пуснатите кораби.
7. Да се изведат имената на всички битки, в които е повреден (damaged) поне един
японски кораб.
8. Да се изведат имената и класовете на всички кораби, пуснати на вода една година след
кораба 'Rodney' и броят на оръдията им е по-голям от средния брой оръдия на
класовете, произвеждани от тяхната страна.
9. Да се изведат американските класове, за които всички техни кораби са пуснати на вода
в рамките на поне 10 години (например кораби от клас North Carolina са пускани в
периода от 1911 до 1941, което е повече от 10 години, докато кораби от клас Tennessee
са пуснати само през 1920 и 1921 г.).
10. За всяка битка да се изведе средният брой кораби от една и съща държава (например в
битката при Guadalcanal са участвали 3 американски и един японски кораб, т.е.
средният брой е 2).
11. За всяка държава да се изведе: броят на корабите от тази държава; броя на битките, в
които е участвала; броя на битките, в които неин кораб е потънал ('sunk') (ако някоя от
бройките е 0 – да се извежда 0).
12. За всеки актьор/актриса изведете броя на различните студиа, с които са записвали филми.
13. За всеки актьор/актриса изведете броя на различните студиа, с които са записвали филми, 
включително и за тези, за които нямаме информация в какви филми са играли.
14. Изведете имената на актьорите, участвали в поне 3 филма след 1990 г.
15. Да се изведат различните модели компютри, подредени по цена на най-скъпия конкретен 
компютър от даден модел.
16. Изведете броя на потъналите американски кораби за всяка проведена битка с поне един 
потънал американски кораб.
17. Битките, в които са участвали поне 3 кораба на една и съща страна.
18. Имената на класовете, за които няма кораб, пуснат на вода след 1921 г., но имат пуснат поне 
един кораб.
19. (*) За всеки кораб намерете броя на битките, в които е бил увреден. Ако корабът не е 
участвал в битки или пък никога не е бил увреждан, в резултата да се вписва 0.
20. (*) Намерете за всеки клас с поне 3 кораба броя на корабите от този клас, които са победили 
в битка.
*/

--1
use movies;

select distinct  movietitle, movieyear
from starsin
where movieyear < 1982 and starname not like '%k%' and starname not like '%b%'
order by movieyear;

--2
select title, length / 60 as hours
from movie
where year in (select year
				from movie
				where title = 'Terms of Endearment')
	  and (length < (select length
				from movie
				where title = 'Terms of Endearment')
				or length is NULL);

--3

select name
from movieexec
where name in ( select starname
					from starsin
					where movieyear > 1985
					intersect
					select starname
					from starsin
					where movieyear < 1980)

--4

select title
from movie
where incolor = 'n' and year < (select min(year)
								from movie
								where incolor = 'y')
group by studioname, title;

--5

select name, address, count(starname)
from studio
left join movie on name = studioname
left join starsin on title = movietitle
group by name, address
having count(starname) <= 5

--12

select starname, count(distinct studioname)
from starsin
join movie on title = movietitle
group by starname;

--13

select name, count(distinct studioname)
from moviestar
left join starsin on name = starname
left join movie on title = movietitle
group by name;

--14

select starname
from starsin
where movieyear > 1990
group by starname
having count(distinct movietitle) >=3

--15
use pc;

select model, max(price)
from pc 
group by model
order by max(price);

--6
use ships;

select name, class, launched
from ships
where class not like '%k%' and class not like '%i%'
order by launched desc

--7

select battle
from outcomes
where result = 'damaged'
	and ship in (select distinct name
				from classes
				join ships on ships.class = classes.class
				where country = 'Japan');

--8?

select country--, name, s.class
from ships s
join CLASSES on s.class = classes.class
where launched = 1 + ( select launched
					   from ships
					   where name = 'Rodney')
	  and numguns > ( select avg(numguns)
					  from classes
					  where s.country = classes.country
					  group by country )
group by country;

--9

select classes.class
from classes
join ships on ships.class = classes.class
where country = 'USA' 
group by classes.class 
having (max(launched) - min(launched)) >= 10

--10

select battle, avg(ships)
from (  select battle, country, count(ship) as ships
		from outcomes
		join ships on ship = name
		join CLASSES on ships.class = classes.class
		group by battle, country ) stat
group by battle
order by battle;

--11

select country, count(ship) as ships, count(battle) as battles, (select count(*)
																 from classes
																 join ships on classes.class = ships.class
																 join outcomes on ship = name
																 where result = 'sunk'
																 and country = c.country) as sunk
from classes c
left join ships on ships.class = c.class
left join outcomes on ship = name
group by country

--16
use ships;

select battle, count(*)
from outcomes
join ships on ship = name
join classes on ships.class = classes.class
where country = 'USA' and result = 'sunk'
group by battle

--17

select battle, count(*)
from outcomes
join ships on ship = name
join classes on ships.class = classes.class
group by battle, country
having count(*) >=3

--18

select distinct ships.class
from ships
join classes on ships.class = classes.class
where launched <= 1921

--19

select name, battle, sum(case result
						when 'damaged' then 1
						else 0		end) as res
from ships
left join outcomes on ship = name
where result = 'damaged' or result is NULL
group by name, battle;

--20

select classes.class, sum(case result
						when 'ok' then 1
						else 0		end) as res
from classes
left join ships on ships.class = classes.class
left join outcomes on ship = name
group by classes.class
having count(name) >=3 
