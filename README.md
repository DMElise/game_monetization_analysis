# SQL-анализ монетизации и поведения игроков | SQL Game Monetization & Player Analytics

📂 **Файл с SQL-запросами / SQL Queries File:** [`game_monetization_analysis.sql`](./game_monetization_analysis.sql)

---

## 🇷🇺 Русский

### О проекте
Исследовательский и ad hoc-анализ внутриигровой монетизации в RPG-игре (база данных **PostgreSQL**, среда **DBeaver**). 
**Цель исследования:** оценить долю платящих пользователей, проанализировать распределение сумм покупок внутриигровой валюты («райские лепестки»), выявить транзакционные аномалии и определить влияние расы персонажа на покупательскую активность и средний чек.

### Стек и приёмы SQL
`PostgreSQL`, `DBeaver`, табличные выражения (`CTE / WITH`), многотабличные соединения (`LEFT JOIN`, `CROSS JOIN`, `USING`), оконные функции (`SUM(...) OVER ()`), статистические функции (`PERCENTILE_CONT`, `STDDEV`), подзапросы и фильтрация аномалий.

### Ключевые результаты исследования
* **Доля платящей аудитории:** среди всех зарегистрированных пользователей доля платящих (`payer = 1`) составляет **`17,7%`** (а среди совершивших хотя бы одну ненулевую транзакцию — около **`62%`**) и практически не зависит от расы персонажа (`17–19%` во всех группах).
* **Статистика транзакций и аномалии:** проанализировано **`1 307 678` покупок** на общую сумму **`686 615 040`** у.е. Выявлена сильная правосторонняя асимметрия («киты»): среднее значение (`525,69`) в 7 раз выше медианы (`74,86`) при стандартном отклонении `2 517` и максимуме `486 625`. Обнаружено **`907` нулевых покупок** (`0,07%` от всех транзакций).
* **Топ эпических предметов:** абсолютный лидер продаж — **`Book of Legends`** (**`76,87%`** всех продаж, покупают **`88%`** игроков), на втором месте — **`Bag of Holding`** (**`20,81%`** продаж, **`86%`** игроков). Остальные предметы формируют менее `3%` оборота.
* **Ad hoc-анализ по расам персонажей:** самая массовая раса — `Human`, самая малочисленная — `Demon`. Наибольшую частоту покупок на игрока демонстрируют `Human` и `Angel`, а максимальный средний чек (`AOV`) и общие траты на игрока (`ARPPU`) зафиксированы у расы **`Northman`**.

---

## 🇬🇧 English

### Overview
Exploratory and ad-hoc SQL analysis of in-game monetization in an RPG title (**PostgreSQL**, **DBeaver**). 
**Objective:** evaluate the paying user share, analyze the distribution of in-game currency purchases, detect transactional anomalies, and assess how character race impacts purchasing frequency and `ARPPU`.

### Tech Stack & SQL Techniques
`PostgreSQL`, `DBeaver`, Common Table Expressions (`CTE / WITH`), multi-table joins (`LEFT JOIN`, `CROSS JOIN`, `USING`), window functions (`SUM(...) OVER ()`), statistical aggregates (`PERCENTILE_CONT`, `STDDEV`), subqueries, and anomaly filtering.

### Key Findings
* **Paying User Share:** **`17.7%`** of all registered players are marked as paying users (`payer = 1`), and roughly **`62%`** made at least one non-zero purchase — remaining consistent across all character races (`17–19%`).
* **Transaction Distribution & Anomalies:** analyzed **`1,307,678` purchases** totaling **`686,615,040`** in-game currency units. The distribution is heavily right-skewed due to high-spending "whales": mean (`525.69`) is 7x higher than the median (`74.86`), with `STDDEV = 2,517` and `max = 486,625`. Identified **`907` zero-amount anomalies** (`0.07%` of transactions).
* **Top Epic Items:** sales are heavily concentrated in two items — **`Book of Legends`** (**`76.87%`** of all sales, purchased by **`88%`** of buyers) and **`Bag of Holding`** (**`20.81%`** of sales, **`86%`** of buyers).
* **Ad-Hoc Race Segmentation:** `Human` is the largest race by player count and order frequency per user, while **`Northman`** players generate the highest average order value (`AOV`) and total spend per player (`ARPPU`).
