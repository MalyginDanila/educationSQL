--- Напишите запрос для нахождения номера модели, мощности двигателя и грузоподъемности для всех грузовиков стоимостью менее 3500 долларов. Вывести: model, engine_power и load_capacity. 
select model, engine_power, load_capacity from truck
where price < 3500;

--- Найдите производителей грузовиков. Вывести: maker.
select vehicle.maker from vehicle
left join truck on vehicle.model = truck.model
group by maker;

--- Найдите все записи таблицы truck для грузовиков с грузоподъемностью более 1 тонны. 
select * from truck
where load_capacity > 1.0;

--- Для каждого производителя, выпускающего мотоциклы с весом не менее 100 кг, найти мощности двигателей таких мотоциклов. Вывод: производитель, мощность двигателя.
select vehicle.maker, motorcycle.engine_power from vehicle
right join motorcycle on vehicle.model = motorcycle.model
where weight >= 100;

--- Найдите модели и цены всех имеющихся в продаже ТС (любого типа) производителя Multi.
SELECT vehicle.model, 
       COALESCE(car.price, truck.price, motorcycle.price) AS price
FROM vehicle
LEFT JOIN car ON vehicle.model = car.model
LEFT JOIN truck ON vehicle.model = truck.model
LEFT JOIN motorcycle ON vehicle.model = motorcycle.model
WHERE vehicle.model LIKE '%Multi%';

--- Найдите производителя, выпускающего легковые автомобили, но не грузовики. 
SELECT v.maker
FROM vehicle v
WHERE v.type = 'Car'
AND v.maker NOT IN (
    SELECT DISTINCT maker
    FROM vehicle
    WHERE type = 'Truck'
)
GROUP BY v.maker;

--- Найдите производителей легковых авто с мощностью двигателя не менее 700 лошадиных сил. Вывести: maker. 
select vehicle.maker from vehicle
join car on vehicle.model = car.model
where car.engine_power >= 700;

--- Найдите мощности двигателей, совпадающих у двух и более мотоциклов. Вывести: engine_power. 
SELECT m.engine_power
FROM motorcycle m
GROUP BY m.engine_power
HAVING COUNT(*) >= 2;

--- Найдите производителей самых дешевых электрических (Electric) мотоциклов. Вывести: maker, price. 
select vehicle.maker, motorcycle.price from vehicle
join motorcycle on vehicle.model = motorcycle.model
where motorcycle.fuel_type = 'Electric'
order by motorcycle.price ASC
Limit 1;

--- Найдите производителей, которые производили бы как легковые автомобили с мощностью двигателя не менее 300 лошадиных сил, так и грузовики с мощностью двигателя не менее 300 лошадиных сил. Вывести: maker.
SELECT DISTINCT v_car.maker
FROM vehicle v_car
JOIN car c
  ON c.model = v_car.model
JOIN vehicle v_truck
  ON v_truck.maker = v_car.maker
  AND v_truck.type = 'Truck'
JOIN truck t
  ON t.model = v_truck.model
WHERE v_car.type = 'Car'
  AND c.engine_power >= 300
  AND t.engine_power >= 300;

--- Найдите производителей мотоциклов, выпускающих автомобили, у которых мощность двигателя минимальна среди всех автомобилей с максимальным количеством мест. Вывести: maker
SELECT DISTINCT v_mc.maker
FROM vehicle v_mc
JOIN motorcycle m
  ON m.model = v_mc.model
JOIN vehicle v_car
  ON v_car.maker = v_mc.maker
JOIN car c
  ON c.model = v_car.model
WHERE v_mc.type = 'Motorcycle'
  AND v_car.type = 'Car'
  AND c.seats = (
        SELECT MAX(seats)
        FROM car
    )
  AND c.engine_power = (
        SELECT MIN(engine_power)
        FROM car
        WHERE seats = (
            SELECT MAX(seats)
            FROM car
        )
    );

--- Найдите среднюю цену легковых автомобилей и грузовиков, выпущенных производителем Duo2TC. Вывести: одна общая средняя цена (average_price).
SELECT 
    AVG(price) AS average_price
FROM (
    SELECT c.price
    FROM vehicle v
    JOIN car c ON c.model = v.model
    WHERE v.maker = 'Duo2TC'
    
    UNION ALL
    
    SELECT t.price
    FROM vehicle v
    JOIN truck t ON t.model = v.model
    WHERE v.maker = 'Duo2TC'
) AS prices;
