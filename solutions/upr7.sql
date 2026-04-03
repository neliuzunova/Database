--CASE
use movies;

SELECT name,
 CASE gender
 WHEN 'F' THEN 'Female'
 WHEN 'M' THEN 'Male'
 ELSE 'Unknown'
 END as gender
FROM MovieStar;

use pc;

SELECT model, price, CASE
 WHEN price < 900 THEN 'LOW'
 WHEN price > 1100 THEN 'HIGH'
 ELSE 'AVERAGE'
 END AS price_rank
FROM Laptop;

SELECT CASE
 WHEN price < 900 THEN 'LOW'
 WHEN price > 1100 THEN 'HIGH'
 ELSE 'AVERAGE'
 END AS price_rank, COUNT(*) AS num_laptops
FROM Laptop
GROUP BY CASE
 WHEN price < 900 THEN 'LOW'
 WHEN price > 1100 THEN 'HIGH'
 ELSE 'AVERAGE'
 END;

 use ships;

 SELECT battle, date,
 SUM(CASE result
 WHEN 'sunk' THEN 1
 ELSE 0
 END) AS num_sunk,
 SUM(CASE result
 WHEN 'damaged' THEN 1
 ELSE 0
 END) AS num_damaged,
 SUM(CASE result
 WHEN 'ok' THEN 1
 ELSE 0
 END) AS num_ok
FROM outcomes 
JOIN battles 
 ON battle = name
GROUP by battle, date

--Common Table Expressions

use pc;

WITH prices_cte
AS ((SELECT model, price
 FROM laptop)
 UNION ALL
 (SELECT model, price
 FROM pc)
 UNION ALL
 (SELECT model, price
 FROM printer)
)
SELECT model
FROM prices_cte
WHERE price = (SELECT MAX(price)
 FROM prices_cte);

 --Рекурсивни SELECT заявки

 /*
 ● Шаблон:
WITH expression_name (column_list)
AS
(
 -- Дъно
 initial_query 
 UNION ALL
 -- Заявка върху expression_name
 recursive_query 
)
-- Заявка върху expression_name
SELECT *
FROM expression_name;
*/

--zadachi
/* ● Да се изведе статистика 
за броя филмови 
звезди, родени в 
следните периоди:
– Преди 1960
– През 60-те
– През 70-те
– През и след 1980
Таблицата да има две 
колони – период (напр. 
‘60s’) и брой родени.

● Намерете 
имената на 
битките, в които 
са участвали 
поне 3 кораба с 
под 9 оръдия и от 
тях поне два са с 
резултат ‘ok’
*/
--1
use movies;
select *
from moviestar

select  CASE
 WHEN year(birthdate) < 1960 THEN 'older'
 WHEN year(birthdate) < 1970 THEN '60s'
 WHEN year(birthdate) < 1980 THEN '70s'
 ELSE 'newer'
 END AS year_rank , COUNT(*) AS num
from moviestar
group by  CASE
 WHEN year(birthdate) < 1960 THEN 'older'
 WHEN year(birthdate) < 1970 THEN '60s'
 WHEN year(birthdate) < 1980 THEN '70s'
 ELSE 'newer'
 END ;

 --2
 use ships;

 select battle
 from outcomes
 join ships on name = ship
 join classes on classes.class = ships.class
 where numguns < 9
 group by BATTLE
 having count(*) >= 3 and sum(case result 
							  when 'ok' then 1
							  else 0
							  end) >= 2;

