-- Деклариране на първичен ключ
/*
● Ще разгледаме следните 
ограничения:
– Първичен ключ (PRIMARY KEY)PRIMARY KEY)
– UNIQUE
– Външен ключ (PRIMARY KEY)FOREIGN KEY)
– NOT NULL
– CHECK

Първичен ключ на таблица:
● Формира се от една или няколко колони
– Пример: title и year в Movie
● Не се допускат повторения
– Може филми с еднакви заглавия, но годините 
трябва да са различни
● Не се допускат NULL стойности
– За нито една от колоните
● Не може повече от един ПК за една таблица
*/

CREATE TABLE Battles (
 name VARCHAR(20) PRIMARY KEY,
 date DATE
);

 CREATE TABLE Movie (
 title VARCHAR(255),
 year INTEGER,
 length INTEGER,
 inColor CHAR(1),
 studioName CHAR(50),
 producerC# INTEGER,
 PRIMARY KEY (title, year)
);

--UNIQUE
/*
● Върху една или няколко колони на 
една таблица
● Не се допускат повторения
● Допускат се NULL стойности – зависи 
от СУБД
– MS SQL – най-много една стойност NULL
● Може да се дефинират много UNIQUE 
ограничения за една таблица
*/

CREATE TABLE Movie (
 title VARCHAR(255),
 year INTEGER,
 …
 producerC# INTEGER,
 UNIQUE (title, year)
);

CREATE TABLE Movie (
 title VARCHAR(255) UNIQUE,
 year INTEGER UNIQUE,
 …
 producerC# INTEGER
);

--Външен ключ forejgn key
/*
● Върху една или няколко колони
– В предишния пример – върху studioName
● Реферира първичен ключ в друга или дори същата 
таблица
● Броят и типът на съставящите го колони трябва да 
съвпада с тези на PK
– Да разгледаме външния ключ от StarsIn към Movie 
● Допускат се повторения
● Допускат се стойности NULL
● В една таблица може да има много външни ключове

*/

CREATE TABLE Studio (
 name VARCHAR(30) PRIMARY KEY,
 address VARCHAR(255),
 presC# INT REFERENCES MovieExec(cert#)
);
CREATE TABLE Studio (
 name VARCHAR(30) PRIMARY KEY,
 address VARCHAR(255),
 presC# INT,
 FOREIGN KEY (presC#) REFERENCES MovieExec(cert#)
);
CREATE TABLE Studio (
 name VARCHAR(30) PRIMARY KEY,
 address VARCHAR(255),
 presC# INT,
 CONSTRAINT FK_Studio_MovieExec FOREIGN KEY (presC#)
 REFERENCES MovieExec(cert#)
);

/*
FK – политики
за налагане 1)
● По подразбиране (NO ACTION)
– Заявка, която би нарушила референтната цялостност, няма да бъде 
изпълнена
● Добавяне на филм от несъществуващо студио
● Изтриване на студио MGM или таблицата Studio
● Преименуване MGM на Metro-Goldwyn-Mayer в Studio
● Каскадна (CASCADE)
– При изтриване/преименуване на студио се изтриват/променят всички 
негови филми
● SET NULL
– При изтриване/преименуване на студио стойността в studioName за 
съответните филми се променя на NULL
● SET DEFAULT
– Като SET NULL, но се използва DEFAULT стойността за съответната 
колона */

CREATE TABLE Studio (
 name VARCHAR(30) CONSTRAINT PK_Studio PRIMARY KEY,
 address VARCHAR(255),
 presC# INT,
 CONSTRAINT FK_Studio_MovieExec
 FOREIGN KEY (presC#)
 REFERENCES MovieExec(cert#)
 ON DELETE CASCADE
 ON UPDATE SET NULL
);

-- NOT NULL
address VARCHAR(255) NOT NULL,
presC# INT REFERENCES MovieExec(cert#) NOT NULL

--CHECK
/*
● Стойностите в таблицата трябва да отговарят на булево условие
● Ако условието засяга само една колона:

inColor CHAR(1) CHECK (inColor in ('Y', 'N'))

● Ако засяга повече от една колона:
● CREATE TABLE Movie (
 …
 inColor CHAR(1),
 producerC# INTEGER,
 CHECK (inColor = 'N' OR inColor = 'Y' AND year >= 1918)

● Форматът на условието е познатият 
ни от WHERE клаузите
● В MS SQL не е позволено условието 
да съдържа подзаявки

Модификация
на ограничения:

● При вече създадена таблица:
● Добавяне на ограничение:
ALTER TABLE Movie
ADD CONSTRAINT PK_Movie
 PRIMARY KEY (title, year);

● Премахване на ограничения:
● ALTER TABLE Studio
DROP CONSTRAINT PK_Studio, FK_Studio_MovieExec;
);
*/

--задачи
/* 1. а) Да се направи така, 
че да не може два 
филма да имат 
еднаква дължина. 
б) Да се направи така, 
че да не може едно 
студио да има два 
филма с еднаква 
дължина.
2. Изтрийте 
ограниченията, 
създадени в зад. 1.

Зад. 3.
а) За всеки студент се съхранява следната 
информация:
- факултетен номер - от 0 до 99999, първичен ключ;
- име - до 100 символа;
- ЕГН - точно 10 символа, уникално;
- e-mail - до 100 символа, уникален;
- рождена дата;
- дата на приемане в университета - трябва да бъде 
поне 18 години след рождената;
За всички атрибути задължително трябва да има 
зададена стойност (PRIMARY KEY)не може NULL)
б) добавете валидация за e-mail адреса - да бъде във 
формат <низ>@<низ>.<низ>
в) създайте таблица за университетски курсове - 
уникален номер и име.
Всеки студент може да се запише в много курсове и 
във всеки курс може да има записани много студенти.
При изтриване на даден курс автоматично да се 
отписват всички студенти от него
*/
--1
use movies;

alter table movie
add constraint unique_length unique(length);


alter table movie
add constraint u2 unique(studioName, length);

--2

alter table movie
drop constraint u2;

create database deleteme
go
use deleteme
go

--3
CREATE DATABASE test;
GO 
USE test;
GO

CREATE TABLE student (
 fn int check (fn >0 and fn < 100000) PRIMARY KEY NOT NULL,
 name VARCHAR(100) NOT NULL,
 egn CHAR(10) unique NOT NULL,
 email varchar(100) unique NOT NULL,
 birthdate DATE NOT NULL,
 unidate date NOT NULL,
 constraint c1 check (year(unidate) >= 18 + year(birthdate))
);

insert into student
values(81888, 'Ivan Ivanov', '9001012222', 'ivan@gmail.com', '1990-01-01', '2009-01-10');

select * from student;

alter table student
add constraint email_valid check (email like '%_@%_.%_');

update students set email = 'aaaa';

--v

create table courses(
	number int identity primary key,
	name varchar(100) not null
)

insert into courses(name) values('OOP');
insert into courses(name) values('Android');
insert into courses(name) values('iOS');
select * from courses;

create table StudentsIn
(
	student_fn int references student(fn),
	course_id int references courses(number) on delete cascade,
	primary key(student_fn, course_id)
);

insert into StudentsIn values(81888, 2);
insert into StudentsIn values(81888, 3);
insert into StudentsIn values(81888, 4);
select * from StudentsIn;

-- id-тата на всички курсове, в които се е записал студент 81888:
select course_id
from StudentsIn
where student_fn = 81888;

-- факултетните номера на всички студенти, записали се в курс с id=3 (Android):
select student_fn
from StudentsIn
where course_id = 3;

delete from courses
where name = 'iOS';
select * from StudentsIn;

use master
go
drop database deleteme;