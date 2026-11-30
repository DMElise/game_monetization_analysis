# SQL-анализ монетизации и поведения игроков | SQL Game Monetization & Player Analytics

📂 **Файл с SQL-запросами / SQL Queries File:** [`game_monetization_analysis.sql`](./game_monetization_analysis.sql)

---

## 🇷🇺 Русский

### О проекте
Исследовательский и ad hoc-анализ внутриигровой монетизации в RPG-игре (база данных **PostgreSQL**, среда **DBeaver**). 
**Цель исследования:** оценить долю платящих пользователей, проанализировать распределение сумм внутриигровых покупок (валюта «райские лепестки»), выявить аномалии и определить, как игровые характеристики (раса персонажа) влияют на покупательскую активность и средний чек.

### Стек и приёмы SQL
* **СУБД и инструменты:** `PostgreSQL`, `DBeaver`
* **Использованные конструкции:** табличные выражения (`CTE / WITH`), многотабличные соединения (`LEFT JOIN`, `CROSS JOIN`, `USING`), оконные функции (`SUM(...) OVER ()`), статистические функции (`PERCENTILE_CONT`, `STDDEV`), подзапросы и фильтрация аномалий.

### Решённые задачи
1. **Анализ платящей аудитории:** расчёт общей доли платящих игроков (`payer = 1`) и конверсии в платящего в разрезе игровых рас.
2. **Аудит транзакций и аномалий:** расчёт ключевых статистик по сумме покупок (сумма, среднее, медиана, стандартное отклонение), выявление доли аномальных нулевых транзакций (`amount = 0`).
3. **Анализ внутриигрового ассортимента:** рейтинг популярных эпических предметов по объёму покупок, доле в общих продажах и охвату платящей аудитории (с использованием оконных функций).
4. **Ad hoc-исследование по сегментам (расам):** комплексный расчёт продуктовых метрик для каждой расы — конверсия в покупку, среднее число покупок на игрока (`APC`), средний чек (`AOV`) и средние расходы на платящего игрока (`ARPPU`).

---

## 🇬🇧 English

### Overview
Exploratory and ad-hoc SQL analysis of in-game monetization in an RPG title (**PostgreSQL**, **DBeaver**). 
**Objective:** evaluate the share of paying users, analyze the distribution of in-game currency purchases, detect transactional anomalies, and examine how character attributes (race) affect purchasing behavior, order frequency, and `ARPPU`.

### Tech Stack & SQL Techniques
* **Database & Tools:** `PostgreSQL`, `DBeaver`
* **SQL Features Used:** Common Table Expressions (`CTE / WITH`), multi-table joins (`LEFT JOIN`, `CROSS JOIN`, `USING`), window functions (`SUM(...) OVER ()`), statistical aggregates (`PERCENTILE_CONT`, `STDDEV`), subqueries, and anomaly filtering.

### Key Tasks Covered
1. **Payer Base Analysis:** calculated overall payer share (`payer = 1`) and conversion rates across character races.
2. **Transaction & Anomaly Audit:** computed summary statistics for purchase amounts (total revenue, mean, median, standard deviation) and identified zero-amount anomalies (`amount = 0`).
3. **In-Game Item Performance:** ranked epic items by purchase volume, share of total transactions, and payer reach using window functions.
4. **Ad-Hoc Race Segmentation:** evaluated key monetization metrics per race — buyer conversion rate, average purchases per player (`APC`), average order value (`AOV`), and `ARPPU`.
