--- Выведите все записи из таблицы products. Поля в результирующей таблице: product_id, name, price
SELECT product_id,
       name,
       price
FROM   products

--- Выведите все записи из таблицы products, отсортировав их по наименованиям товаров в алфавитном порядке, т.е. по возрастанию. Для сортировки используйте оператор ORDER BY.
SELECT product_id,
       name,
       price
FROM   products
ORDER BY name asc

--- Отсортируйте таблицу courier_actions сначала по колонке courier_id по возрастанию id курьера, потом по колонке action (снова по возрастанию), а затем по колонке time, но уже по убыванию — от самого последнего действия к самому первому. Не забудьте включить в результат колонку order_id.
SELECT action,
       courier_id,
       order_id,
       time
FROM   courier_actions
ORDER BY courier_id, action, time desc limit 1000

--- определите 5 самых дорогих товаров в таблице products, которые доставляет наш сервис. Выведите их наименования и цену.
SELECT name,
       price
FROM   products
ORDER BY price desc limit 5

--- колонки name и price переименуйте соответственно в product_name и product_price.
SELECT name as product_name,
       price as product_price
FROM   products
ORDER BY price desc limit 5

--- определите товар с самым длинным названием в таблице products. Выведите его наименование, длину наименования в символах, а также цену этого товара. Колонку с длиной наименования в символах назовите name_length.
SELECT length(name) as name_length,
       name,
       price
FROM   products
ORDER BY name_length desc limit 1

--- преобразуйте наименования товаров в таблице products так, чтобы от названий осталось только первое слово, записанное в верхнем регистре. Колонку с новым названием, состоящим из первого слова, назовите first_word.
SELECT name,
       split_part(upper(name), ' ', '1') as first_word,
       price
FROM   products
ORDER BY name

--- Измените тип колонки price из таблицы products на VARCHAR. Выведите колонки с наименованием товаров, ценой в исходном формате и ценой в формате VARCHAR. Новую колонку с ценой в новом формате назовите price_char.
SELECT name,
       price,
       price :: varchar as price_char
FROM   products
ORDER BY name

--- Для первых 200 записей из таблицы orders выведите информацию в следующем виде (обратите внимание на пробелы): Заказ № [id заказа] создан [дата] Полученную колонку назовите order_info.
SELECT concat('Заказ №',
              ' ',
              order_id,
              ' ',
              'создан',
              ' ',
              creation_time :: date) as order_info
FROM   orders limit 200

--- Выведите id всех курьеров и их годы рождения из таблицы couriers. Год рождения необходимо получить из колонки birth_date. Новую колонку с годом назовите birth_year. Результат отсортируйте сначала по убыванию года рождения курьера (т.е. от самых младших к самым старшим), затем по возрастанию id курьера.
SELECT courier_id,
       date_part('year', birth_date) as birth_year
FROM   couriers
ORDER BY birth_year desc, courier_id

--- выведите id всех курьеров и их годы рождения, только теперь к извлеченному году примените функцию COALESCE. Укажите параметры функции так, чтобы вместо NULL значений в результат попадало текстовое значение unknown. Названия полей оставьте прежними. Отсортируйте итоговую таблицу сначала по убыванию года рождения курьера, затем по возрастанию id курьера.
SELECT courier_id,
       coalesce(cast(date_part('year', birth_date) as varchar), 'unknown') as birth_year
FROM   couriers
ORDER BY birth_year desc, courier_id

--- Выведите id и наименования всех товаров, их старую и новую цену. Колонку со старой ценой назовите old_price, а колонку с новой — new_price.
SELECT product_id,
       name,
       price as old_price,
       price * 1.05 as new_price
FROM   products
ORDER BY new_price desc, product_id

--- повысьте цену всех товаров на 5%, только теперь к колонке с новой ценой примените функцию ROUND. Выведите id и наименования товаров, их старую цену, а также новую цену с округлением. Новую цену округлите до одного знака после запятой, но тип данных не меняйте. Результат отсортируйте сначала по убыванию новой цены, затем по возрастанию id товара.
SELECT product_id,
       name,
       price as old_price,
       round(price * 1.05, 1) as new_price
FROM   products
ORDER BY new_price desc, product_id

--- Повысьте цену на 5% только на те товары, цена которых превышает 100 рублей. Цену остальных товаров оставьте без изменений. Также не повышайте цену на икру, которая и так стоит 800 рублей. Выведите id и наименования всех товаров, их старую и новую цену. Цену округлять не нужно.
SELECT product_id,
       name,
       price as old_price,
       case when price = 800 then price
            when price > 100 then price*1.05
            else price end as new_price
FROM   products
ORDER BY new_price desc, product_id

--- Вычислите НДС каждого товара в таблице products и рассчитайте цену без учёта НДС. Выведите всю информацию о товарах, включая сумму налога и цену без его учёта. Колонки с суммой налога и ценой без НДС назовите соответственно tax и price_before_tax. Округлите значения в этих колонках до двух знаков после запятой.
SELECT product_id,
       name,
       price,
       round((price/1.2)*0.2, 2) as tax,
       round(price-((price/1.2)*0.2), 2) as price_before_tax
FROM   products
ORDER BY price_before_tax desc, product_id

