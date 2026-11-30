/* Проект «Секреты Тёмнолесья»
 * Цель проекта: изучить влияние характеристик игроков и их игровых персонажей 
 * на покупку внутриигровой валюты «райские лепестки», а также оценить 
 * активность игроков при совершении внутриигровых покупок
 * 
 * Автор: Елисеева Дарья
 * Дата: апрель 2026
*/

-- Часть 1. Исследовательский анализ данных
-- Задача 1. Исследование доли платящих игроков

-- 1.1. Доля платящих пользователей по всем данным:
-- на основании таблицы users рассчитываем общее количество игроков, количество платящих игроков, долю платящих игроков от общего количества зарегестрированных--
SELECT COUNT (id) AS количество_игроков,
		(SELECT COUNT (id)
				FROM fantasy.users
				WHERE payer = '1') AS платящие_игроки,
		ROUND (((SELECT COUNT (id)
				FROM fantasy.users
				WHERE payer = '1') / COUNT (id):: numeric)*100, 2) AS доля_платящих_игроков
FROM fantasy.users;
-- 1.2. Доля платящих пользователей в разрезе расы персонажа:
-- на основании таблицы users рассчитываем количество игроков, количество платящих игроков, долю платящих игроков в разбивке по расам игроков--
-- считаем количество платящих игроков для каждой расы--
WITH pay_race AS (SELECT race_id,
					COUNT (race_id) AS pay_race_id
				FROM fantasy.users
				WHERE payer = '1'
				GROUP BY race_id)
-- для каждой расы определяем количество платящих игроков и их долю от общего количества игроков
SELECT fr.race AS раса,
		pr.pay_race_id AS количество_платящих_игроков,
		COUNT (fu.race_id) AS общее_количество_игроков,
		ROUND ((pr.pay_race_id/ COUNT (fu.race_id):: numeric)*100, 2) AS доля_платящих_игроков
FROM fantasy.users AS fu
LEFT JOIN pay_race AS pr ON fu.race_id = pr.race_id
LEFT JOIN fantasy.race AS fr ON fu.race_id = fr.race_id
GROUP BY fr.race_id, pr.pay_race_id
ORDER BY доля_платящих_игроков DESC;
-- Задача 2. Исследование внутриигровых покупок
-- 2.1. Статистические показатели по полю amount:
-- по полю amount таблицы events рассчитываем общее количетсво покупок, сумму покупок, минимальное, максимальное и среднее значения покупки, медиану и стандарное отклонение
SELECT COUNT (transaction_id ) AS количество_покупок,
		SUM (amount) AS сумма_покупок,
		MIN (amount) AS минимальная_сумма_покупки,
		MAX (amount) AS максимальная_сумма_покупки,
		ROUND (AVG (amount):: numeric, 2) AS средняя_сумма_покупки,
		ROUND ((PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY amount)):: numeric ,2) AS медиана,
		ROUND (STDDEV (amount)::NUMERIC , 2) AS стандартное_отклонение
FROM fantasy.events;
-- 2.2: Аномальные нулевые покупки:
-- рассчитываем долю нулевых покупок от общего количества покупок
SELECT COUNT (transaction_id) AS общее_количество_покупок,
	   (SELECT COUNT (transaction_id) 
				FROM fantasy.events 
				WHERE amount = '0') AS количество_нулевых_покупок,
		ROUND (((SELECT COUNT (transaction_id) FROM fantasy.events WHERE amount = '0') / COUNT (transaction_id)::numeric)*100 , 2) AS доля_нулевых_покупок
FROM fantasy.events;
-- 2.3: Популярные эпические предметы:
-- для каждого эпического предмета считаем количетсво покупок, долю покупок от общего количества, долю игроков, покупающих предметы
SELECT fi.game_items AS эпический_предмет,
       fp.item_code_count AS количетсво_покупок,
	   ROUND ((fp.item_code_count / SUM (fp.item_code_count) OVER ())*100 , 2) AS доля_покупок_предмета,
	   ROUND((fp.id_count / total_payers::numeric)*100, 2) AS доля_игроков
-- формируем подзапрос, выводящий список эпических предметов, количетсво покупок предмета и количетсво уникальных пользователей, купивших предмет, исключая нулевые покупки
 FROM ( 
		SELECT item_code, COUNT (transaction_id) AS item_code_count, COUNT (DISTINCT id) AS id_count
		FROM fantasy.events
		WHERE amount <> 0
		GROUP BY item_code) AS fp
-- считаем общее количество плятящих игроков -- 
CROSS JOIN (SELECT COUNT (DISTINCT id) AS total_payers FROM fantasy.events) AS total_payers
LEFT JOIN fantasy.items AS fi ON fp.item_code = fi.item_code
ORDER BY количетсво_покупок DESC;
-- Часть 2. Решение ad hoc-задачи
-- Задача: Зависимость активности игроков от расы персонажа:
-- считаем количество игроков
WITH gamers_stat AS (
    				SELECT race_id, 
    						COUNT(id) AS total_gamers
    				FROM fantasy.users
    				GROUP BY race_id),
-- Считаем статистику по покупателям, исключая нулевые покупки
buyers_stat AS (
    			SELECT race_id, 
    					COUNT(id) AS total_buyers, 
    					AVG(payer) AS payer_buyers_share
    			FROM fantasy.users
    			WHERE id IN (SELECT id FROM fantasy.events WHERE amount > 0)
    			GROUP BY race_id),
-- Считаем статистику по покупкам, исключая нулевые покупки
orders_stat AS (
    			SELECT race_id, 
    					COUNT(transaction_id) AS total_orders, 
    					SUM(amount) AS total_amount
    			FROM fantasy.events JOIN fantasy.users USING(id)
    			WHERE amount > 0
    			GROUP BY race_id)
-- формируем итоговый запрос 
SELECT fr.race AS раса,
		gs.total_gamers AS колво_игроков,
		bs.total_buyers AS платящие_игроки,
		ROUND (bs.payer_buyers_share*100 ,2) AS доля_платящих,
		ROUND ((bs.total_buyers / gs.total_gamers::numeric)*100 , 2) AS доля_соверш_покупки,
		os.total_orders / bs.total_buyers AS колво_покупок_на_игрока,
		ROUND ((os.total_amount::numeric / os.total_orders), 2) AS средняя_стоимость_покупки,
        ROUND ((os.total_amount::numeric / bs.total_buyers),2) AS средние_расходы_игрока
FROM gamers_stat AS gs
LEFT JOIN buyers_stat AS bs ON gs.race_id = bs.race_id
LEFT JOIN orders_stat AS os ON gs.race_id= os.race_id 
LEFT JOIN fantasy.race AS fr ON gs.race_id = fr.race_id 
ORDER BY колво_игроков DESC;

