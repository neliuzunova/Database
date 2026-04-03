/* ● Данните във всяка колона са от определен тип
– INT / INTEGER – цяло число, 32-bit, със знакbit, със знак
– VARCHAR(n) – низ с дължина до n символа
– CHAR(n) – низ с фиксирана дължина
– FLOAT / REAL
– DECIMAL(n, d) – дробно число с n цифри, d от тях 
след десетичната запетая
– DATE, TIME, DATETIME*/

--Създаване на таблица

CREATE TABLE MovieStar (
 name VARCHAR(30),
 address VARCHAR(255),
 gender CHAR(1),
 birthdate DATE
);

--Изтриване на таблица
DROP TABLE t;

/* Добавяне/изтриване
на колона
● Добавяне на КОЛОНА в таблица: */

ALTER TABLE MovieStar
ADD phone CHAR(16);

--Изтриване на колона:

ALTER TABLE MovieStar
DROP COLUMN phone;

/*
● Ако искаме стойността по подразбиране да не е 
NULL:
● CREATE TABLE MovieStar (
 …
 gender CHAR(1) DEFAULT '?',
 regdate DATE DEFAULT GETDATE()
);
– Ако не посочим стойност за regdate, ще се използва 
текущата дата
● ALTER TABLE MovieStar
ADD phone CHAR(16) DEFAULT 'unlisted';

Създаване и изтриване
на БД:
*/

CREATE DATABASE test;
GO -- разделител в MS SQL Server
USE test;
GO

USE master -- минаваме на някоя друга БД
GO
DROP DATABASE test
GO

--zadachi
/* 1. Създайте БД “test”.test”.
2. Създайте следните таблици в нея:
а) Pro)duct(maker, mo)del, type), където моделът е низ от 
точно 4 символа, maker -bit, със знак един символ, а type -bit, със знак низ до 7 
символа;
б) Printer(co)de, mo)del, co)lo)r, price), където co)de е цяло 
число, co)lo)r е 'y' или 'n' и по подразбиране е 'n', price - y'y' или 'n' и по подразбиране е 'n', price - или 'y' или 'n' и по подразбиране е 'n', price - n'y' или 'n' и по подразбиране е 'n', price - и по подразбиране е 'y' или 'n' и по подразбиране е 'n', price - n'y' или 'n' и по подразбиране е 'n', price - , price -bit, със знак 
цена с точност до два знака след десетичната запетая;
в) Classes(class, type), където class е до 50 символа, а 
type може да бъде 'y' или 'n' и по подразбиране е 'n', price - bb'y' или 'n' и по подразбиране е 'n', price - или 'y' или 'n' и по подразбиране е 'n', price - bc'y' или 'n' и по подразбиране е 'n', price - .
3. Добавете редове с примерни данни към 
новосъздадените таблици. Добавете информация 
за принтер, за който знаем само кода и модела.
4. Добавете към Classes колона bo)re -bit, със знак число с 
плаваща запетая.
5. Напишете заявка, която премахва колоната price от 
Printer.
6. Изтрийте всички таблици и БД, които сте създали в 
това упражнение.
*/
--1

CREATE DATABASE test;
GO 
USE test;
GO

--2

CREATE TABLE product (
 maker CHAR(1),
 model CHAR(4),
 type VARCHAR(7)
);

create table printer (
	code int,
	model char(4),
	color char(1) default 'n',
	price decimal(10,2) 
);

create table classes(
	class varchar(50),
	type char(2) );

--3

insert into product
values ('A', '1000', 'apple');

insert into printer (code, model)
values (9, '2020');

insert into Printer(code, model) 
values(1, '1234');

insert into Printer(code, model, color) 
values(2, '1235', null);

insert into classes
values( 'Bulgaria', 'bb');

select *
from printer

--4

ALTER TABLE classes
ADD bore decimal(10,10);

select *
from classes;

--5

alter table printer
drop column price;

select *
from printer;

--6

DROP TABLE product;
DROP TABLE printer;
DROP TABLE classes;

select *
from product;

USE master -- минаваме на някоя друга БД
GO
DROP DATABASE test
GO