/*
Добавяне на редове

INSERT INTO Т (C1, ..., Cn)
VALUES (v1, ..., vn);

 Ако не посочим дадена колона (и съответно 
стойност за нея), стойността ще бъде NULL*

INSERT INTO Т (C1, ..., Cn)
VALUES (v1,1, ..., v1,n),
 (v2,1, ..., v2,n),
 (v3,1, ..., v3,n);

*/

use ships;

select *
from battles

INSERT INTO Battles (name, date)
VALUES ('Denmark Strait', '1941-05-24');

INSERT INTO Battles
VALUES ('Denmark ', '1941-05-24');

use movies;

select *
from studio;

INSERT INTO Studio(name)
SELECT DISTINCT studioName
FROM Movie
WHERE studioName
 NOT IN (SELECT name
 FROM Studio);

/* Изтриване на редове 

DELETE FROM T
WHERE <condition>;

● Промяна на стойности

UPDATE T
SET C1 = <expression1>, …
WHERE <condition>;

UPDATE Printer
SET price = price * 0.9
WHERE color = 'y>;

begin transaction; -- изпълняваме този ред
-- пишем си заявки и ги изпълняваме по познатия начин:
delete from starsin;
select * from starsin; -- редовете са изтрити

-- накрая пишем:
rollback transaction;
-- всичко се връща в първоначалното си състояние
select * from starsin;
*/

use ships;

select *
from battles

DELETE FROM Battles
WHERE name like 'Denmark%';

--zadachi
/* 1. Да се добави информация за 
актрисата Nicole Kidman. За 
нея знаем само, че е родена 
на 20-и юни 1967.
2. Да се изтрият всички 
продуценти с печалба 
(networth) под 10 милиона.) под 10 милиона.
3. Да се изтрие информацията 
за всички филмови звезди, за 
които не се знае адресът.
4. Да се добави титлата „Pres.“ Pres.“ 
пред името на всеки 
продуцент, който е и 
президент на студио.
*/
--1.1
use movies;

select *
from moviestar;

begin transaction;

INSERT INTO moviestar (name, gender, BIRTHDATE)
VALUES ('Nicole Kidman', 'F', '1967-06-20');

rollback transaction;

--1.2

select *
from MOVIEEXEC;

DELETE FROM MOVIEEXEC
WHERE networth < 10000000;

--1.3

select *
from moviestar

delete from moviestar
where address is NULL

--1.4

select *
from MOVIEEXEC
where PRODUCERC# in (select PRESC#
					 from studio )

UPDATE MOVIEEXEC
SET name = 'Pres. ' + name
WHERE CERT# in (select PRESC#
				from studio )

/* 1. Използвайки две INSERT заявки, съхранете в базата от данни 
факта, че персонален компютър модел 1100 е направен от 
производителя C, има процесор 2400 MHz, RAM 2048 MB, 
твърд диск 500 GB, 52x DVD устройство и струва $299. Нека 
новият компютър има код 12. Забележка: моделът и CD са от 
тип низ.
Упътване: самото вмъкване на данни е очевидно как ще стане, помислете в какъв ред е пологично да са двете заявки.
2. Да се изтрие всичката налична информация за компютри 
модел 1100.
3. За всеки персонален компютър се продава и 15-инчов лаптоп 
със същите параметри, но с $500 по-скъп. Кодът на такъв 
лаптоп е със 100 по-голям от кода на съответния компютър. 
Добавете тази информация в базата.
4. Да се изтрият всички лаптопи, направени от производител, 
който не произвежда принтери.
5. Производител А купува производител B. На всички продукти 
на В променете производителя да бъде А.
6. Да се намали два пъти цената на всеки компютър и да се 
добавят по 20 GB към всеки твърд диск. Упътване: няма нужда 
от две отделни заявки.
7. За всеки лаптоп от производител B добавете по един инч към 
диагонала на екрана.
*/
--2.1
use pc;

select *
from product

insert into product 
values ('C', '1100', 'PC')

insert into pc
values (12, '1100', 2400, 2048, 500, '52x', 299)

--2.2

delete from pc
where model = '1100'

delete from product
where model = '1100'

--2.3

select *
from laptop

insert into laptop
select code + 100, model, speed, ram, hd, price + 500, 15
from pc

--2.4

delete from laptop
where model in
(select model 
from product
where maker not in ( select maker
					 from product
					 where type = 'printer' ) and type = 'laptop');

--2.5

update product
set maker = 'A'
where maker = 'B'

--2.6

update pc
set price = price / 2 , hd = 20 + hd

--2.7

update laptop
set screen = screen + 1
where model in ( select model
				 from product
				 where maker = 'B')

/* 1. Два британски бойни кораба (type = 'bb') от 
класа Nelson - Nelson и Rodney - са били 
пуснати на вода едновременно през 1927 г. 
Имали са девет 16-инчови оръдия (bore) и 
водоизместимост от 34 000 тона 
(displacement). Добавете тези факти към 
базата от данни.
2. Изтрийте от Sh) под 10 милиона.ips всички кораби, които са 
потънали в битка.
3. Променете данните в релацията Classes така, 
че калибърът (bore) да се измерва в 
сантиметри (в момента е в инчове, 1 инч ~ 
2.54 см) и водоизместимостта да се измерва в 
метрични тонове (1 м.т. = 1.1 т.)
4. Изтрийте всички класове, от които има помалко от три кораба.
5. Променете калибъра на оръдията и 
водоизместимостта на класа Iowa, така че да 
са същите като тези на класа Bismarck.
*/
--3.1
use ships;

select *
from ships

insert into classes
values ('Nelson', 'bb', 'Gt.Britain' , 9, 16, 34000 );

insert into ships
values ('Nelson', 'Nelson', 1927);

insert into ships
values ('Rodneyy', 'Nelson', 1927);

--3.2

delete from ships
where name in (select ship
				from outcomes
				where result = 'sunk');

--3.3

update classes
set bore = bore * 2.54 ,
displacement = displacement / 1.1 ;

--3.4

delete from classes
where class not in ( select class
					 from ships
					 group by class
					 having count (*) >= 3 );

--3.5

update classes
set bore = (select bore
			from classes where class = 'Bismark' ),
	displacement = (select displacement
					from classes where class = 'Bismark' )
where class = 'Iowa';

--
begin transaction;
rollback;

