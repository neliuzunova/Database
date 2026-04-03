/* тригери

CREATE TRIGGER <name>
ON <table_or_view>
{AFTER|INSTEAD OF} <DML_operations>
AS <body>;

● <DML_operations> е INSERT / UPDATE / 
DELETE или комбинация от някои от тях

● Изтриване:
DROP TRIGGER <name>;
● Някой изпълнява DML операция 
върху дадена таблица
– Тригер не се извиква по име
● AFTER – след успешно изпълнение 
на DML операцията
● INSTEAD OF – вместо операцията
● В други СУБД има и BEFORE

AFTER тригери
● Изпълняват се след успешно завършване 
на INSERT/UPDATE/DELETE
– Ако заявката нарушава ограничение, не се стига 
до изпълнение на AFTER тригера
● Може да имаме много AFTER тригери върху 
една и съща комбинация от таблица и 
операция
– Допълнителен материал: можем да укажем кой 
да бъде изпълнен първи и кой – последен
● Само върху таблициINSTEAD OF тригери
● DML операцията, която е предизвикала 
изпълнението на тригера, не се 
изпълнява
– Не се проверяват ограничения за нея
● Най-много един тригер
● Както за таблици, така и за изгледи
● С тях можем да реализираме BEFORE 
тригери

AFTER тригери –
пример №1
● Да се направи така, че при добавяне на нов клас 
автоматично да се добавя и нов кораб със същото 
име и с година на пускане на вода = null
*/
use ships;

CREATE TRIGGER tr1
ON Classes
AFTER INSERT
AS
 INSERT INTO Ships(name, class)
 SELECT class, class
 FROM Inserted;

INSERT INTO Classes
VALUES  ('Test 1', 'bb', 'Bulgaria', 20, 20, 50000),
		('Test 2', 'bc', 'Bulgaria', 18, 21, 45000);

SELECT *
FROM Ships
WHERE name LIKE 'Test %';DROP TRIGGER tr1;/*● При изтриване на кораб автоматично да се изтрива и 
неговият клас, ако няма повече кораби от този клас*/CREATE TRIGGER tr2
ON Ships
AFTER DELETE
AS
 DELETE FROM Classes
 WHERE class NOT IN (SELECT class
 FROM Ships)
 AND class IN (SELECT class
 FROM Deleted);DELETE FROM Ships
WHERE name LIKE 'Test %';SELECT *
FROM Classes
WHERE class LIKE 'Test %';DROP TRIGGER tr2;/*Да се направи така, че ако при 
добавяне на кораб годината му на 
пускане е по-голяма от текущата 
година, то годината да бъде 
променена на null */CREATE TRIGGER tr3
ON Ships
INSTEAD OF INSERT
AS
 INSERT INTO Ships(name, class, launched)
 SELECT name, class, 
 CASE
 WHEN launched > YEAR(getdate()) THEN NULL
 ELSE launched
 END
 FROM Inserted;--orCREATE TRIGGER tr3
ON Ships
INSTEAD OF INSERT
AS	INSERT INTO Ships
	SELECT *
	FROM Inserted
	WHERE launched <= YEAR(getdate())
	UNION ALL
	SELECT name, class, null
	FROM Inserted
	WHERE launched > YEAR(getdate());INSERT INTO Ships VALUES ('Test', 'Iowa', 2250);
SELECT * FROM Ships WHERE name = 'Test';
DELETE FROM Ships WHERE name = 'Test';
DROP TRIGGER tr3;--orCREATE TRIGGER tr3_2
ON Ships
AFTER INSERT
AS
 UPDATE Ships
 SET launched = NULL
 WHERE name IN (SELECT name
 FROM Inserted
 WHERE launched > YEAR(getdate()));/*● При промяна на черно-бял филм 
на цветен съответният продуцент 
да получава $100000

● Ако в една UPDATE заявка са 
били променени няколко филма 
на един продуцент, той да получи 
само веднъж 100000*/use movies;CREATE TRIGGER tr4
ON Movie
AFTER UPDATE
AS
 UPDATE MovieExec
 SET networth = networth + 100000
 WHERE cert# IN (SELECT i.producerc#
				FROM Deleted d
				JOIN Inserted i ON d.title = i.title AND d.year = i.year
				WHERE d.inColor = 'N' AND i.inColor = 'Y');SELECT * FROM MovieExec WHERE cert# IN (SELECT producerC#
										FROM Movie WHERE inColor = 'N');
UPDATE Movie SET inColor = 'Y';
SELECT * FROM MovieExec;
UPDATE Movie SET inColor = 'N' WHERE year = 2001;
SELECT * FROM MovieExec; -- няма промяна
DROP TRIGGER tr4;/*Валидация 
на данни с тригер (1)
● Даден кораб не може да участва в 
битка, преди да бъде пуснат на вода
● Да не се допуска промяна на данните в 
Outcomes, ако промените водят до 
нарушаването на горното изискване
● Aко се добавят/обновяват няколко реда 
и поне един от тях нарушава условието 
за коректност, цялата операция да бъде 
отменена*/use ships;CREATE TRIGGER tr5
ON Outcomes
AFTER INSERT, UPDATE
AS
 IF EXISTS (SELECT *
 FROM Inserted
 JOIN Ships ON ship = Ships.name
 JOIN Battles ON battle = Battles.name
 WHERE launched > YEAR(Battles.date))


 BEGIN
 RAISERROR('Error: ship is launched after the battle', 16, 10);
 -- има само едно "е"
 ROLLBACK;
 END;

--Проверка:

INSERT INTO Outcomes(ship, battle, result)
VALUES ('Iowa', 'North Atlantic', 'sunk');
SELECT * FROM Outcomes WHERE ship = 'Iowa';
DROP TRIGGER tr5;CREATE VIEW SunkShips
AS
 SELECT ship, battle
 FROM outcomes
 WHERE result = 'sunk';GO
-- UPDATE и DELETE могат да се изпълнят безпроблемно,
-- но при INSERT новият ред би имал result = null
CREATE TRIGGER tr6
ON SunkShips
INSTEAD OF INSERT
AS
 INSERT INTO OUTCOMES(ship, battle, result)
 SELECT ship, battle, 'sunk'
 FROM Inserted;--zadachi--от мудъл:/* -- Пример 2. При изтриване на кораб автоматично да се изтрива и неговият клас, ако
-- няма повече кораби от този клас.
-- Забележка: ако преди това е имало класове без кораби - да не се пипат.
create trigger t2
on ships
after delete
as
    delete from classes
    where class not in (select class from ships)
        and class in (select class from deleted);
go
-- Забележка: клас без кораби може да се получи и при update
-- Забележка: ако не използвахме deleted,
-- а направо ships, щяхме да изтрием и  
-- класове, които са били празни и преди
-- съответната delete операция
 
-- тестване:
-- в предишната задача вече сме добавили нов клас и нов кораб, ще използваме тях
delete from ships
where name like 'Test %';
select *  
from classes
where class like  'Test %';
drop trigger t2;
go
 
 
use movies;
 
-- 1.1.
-- понеже има външен ключ, първо трябва да добавим Брус Уилис в MovieStar:
insert into moviestar values('Bruce Willis', 'somewhere', 'M', '2020-01-01');
 
create trigger t
on movie
after insert
AS  
    insert into STARSIN(movietitle, movieyear, STARNAME)
    select title, year, 'Bruce Willis'
    from inserted
    where title like '%save%' or title like '%world%';
 
insert into movie
values('Armageddon, save, world', 1998, 120, 'y', 'MGM', 123);
 
select * from starsin;
 
drop trigger t;
 
-- 1.2. Да се напише тригер за таблицата MovieExec, който не позволява  
-- средната стойност на Networth да е по-малка от 500 000 (ако при промени в  
-- таблицата тази стойност стане по-малка от 500 000, промените да бъдат  
-- отхвърлени).
create trigger t
on movieexec
after insert, update, delete
as
    if (select AVG(networth)
        from movieexec) < 500000
    begin
        raiserror('Error: Average networth cannot be < 500000', 16, 10);
        rollback;
    end;
 
-- 1.3.
-- MS SQL не поддържа ON DELETE SET NULL. Да се реализира с  
-- тригери за външния ключ movie.producerc#
go
use movies;
go
 
create trigger t
on movieexec
instead of delete --не може after trigger заради FK!
as
begin
    update movie
    set producerc# = null
    where producerc# in (select cert# from deleted);
 
    -- следващата операция е тази, която по принцип щеше да се изпълни и без тригер
    delete from movieexec
    where cert# in (select cert# from deleted);
end;
 
-- ако имаме INSTEAD OF INSERT и искаме да изпълним INSERT заявката, която е била предвидена:
-- INSERT INTO <table>
-- SELECT * FROM INSERTED;
 
go
 
-- 1.4.
-- При добавяне на нов запис в StarsIn, ако новият кортеж указва несъществуващ
-- филм или актьор, да се добавят липсващите данни в съответната таблица
-- (неизвестните данни да бъдат NULL):
create trigger t
on starsin
instead of insert
as
begin
    insert into moviestar(name)
    select distinct starname
    from inserted
    where starname not in (select name from moviestar);
    
    insert into movie(title, year)
    select distinct movietitle, movieyear
    from inserted
    where not exists (select * from movie
                      where title = movietitle and YEAR = movieyear);
    
    insert into starsin
    select * 
    from inserted;
end;
 
use pc;
-- 2.1.
create trigger t  
on laptop
after DELETE  
as
    insert into pc 
    select code + 100, '1121', speed, ram, hd, '52x', price
    from deleted
    where model in (select model 
                    from product 
                    where maker = 'D');
 
drop trigger t;
 
 
-- 2.2. При промяна на цената на някой компютър се уверете, че
-- няма по-евтин компютър със същата честота на процесора.
create trigger t22
on pc
after UPDATE  
as
    if exists (select *
                from pc p
                where exists (select * 
                                from pc 
                                where price < p.price and speed = p.speed)
                    and code in (select i.code
                                from deleted d
                                join inserted i on d.code = i.code
                                where d.price != i.price))
    begin
        raiserror('...', 16, 10);
        rollback;
    end;
 
-- 2.3. Никой производител на компютри не може да произвежда и принтери;
use pc;
create trigger t
on product
after insert, update
as
if exists  (select *  
            from Product p1
            join Product p2 on p1.maker = p2.maker
            where p1.type = 'PC' and p2.type = 'Printer')
begin
    raiserror('...', 16, 10);
    rollback;
end;
 
-- 2.5. При променяне на данните в таблицата Laptop се уверете, че средната  
-- цена на лаптопите за всеки производител е поне 2000;
create trigger t
on laptop
after update
as
if exists  (select maker
            from laptop
            join Product on laptop.model = Product.model
            group by maker
            having AVG(price) < 2000)
begin
    raiserror('...', 16, 10);
    rollback;
end;
 
-- 2.7.
create trigger t27
on printer
instead of insert  
AS  
    insert into printer 
    select *
    from inserted
    where color != 'y' or type != 'Matrix';
-- или: where not (type = 'Matrix' and color = 'y');
 
-- 3.2.
use ships;
 
create view ShipsCount
as  
    select c.class, count(s.name) as ships
    from CLASSES c
    left join ships s on c.class = s.CLASS
    group by c.class;
 
select * from ShipsCount;
 
create trigger t
on ShipsCount
instead of DELETE  
as
begin
    delete from SHIPS 
    where class in (select class from deleted);
 
    delete from CLASSES 
    where class in (select class from deleted);
end
 
INSERT INTO Classes
VALUES ('Test 1', 'bb', 'Bulgaria', 20, 20, 50000),
('Test 2', 'bc', 'Bulgaria', 18, 21, 45000);
 
insert into SHIPS  
values ('Test Ship', 'Test 1', 2020);
 
delete from ShipsCount  
where class = 'Test 1';
 
select * from classes where class like 'Test%';
 
 
-- 3.3. Никой клас не може да има повече от два кораба
create trigger t
on ships
after insert, update
as
if exists  (select class
            from ships
            group by class
            having COUNT(*) > 2)
begin
    raiserror('...', 16, 10);
    rollback;
end;
 
-- 3.5. подобно нещо вече направихме за outcomes, но трябва тригер и за battles
 
create trigger t
on outcomes
after insert, update
as
if exists  (select *
            from outcomes o1
            join battles b1 on o1.battle = b1.name
            join outcomes o2 on o1.ship = o2.ship
            join battles b2 on o2.battle = b2.name
            where o1.result = 'sunk'
            and b1.date < b2.date)
begin
    raiserror('...', 16, 10);
    rollback;
end;
-- същият тригер и за battles, но само за update*/
