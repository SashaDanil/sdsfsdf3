-- Задание 3: полная стоимость заказа покупателя
-- (количество продукции * (стоимость материалов + стоимость операций по спецификации))

-- 1) Стоимость материалов и операций на 1 изделие
SELECT 
    'Материалы' AS tip,
    n.name,
    ss.quantity AS norma,
    n.price AS cena,
    ROUND(ss.quantity * n.price, 2) AS summa
FROM Sostav_specifikacii ss
JOIN Nomenklatura n ON n.id = ss.material_id
WHERE ss.specification_id = 1

UNION ALL

SELECT 
    'Операции' AS tip,
    n.name,
    os.quantity AS norma,
    n.price AS cena,
    ROUND(os.quantity * n.price, 2) AS summa
FROM Operaciya_specifikacii os
JOIN Nomenklatura n ON n.id = os.operation_id
WHERE os.specification_id = 1;

-- 2) Итоговая стоимость заказа (на 2 шт)
SELECT 
    zp.number AS nomer_zakaza,
    zp.date,
    p.quantity AS kolichestvo,
    ROUND(p.quantity * (
        (SELECT SUM(ss.quantity * n.price) 
         FROM Sostav_specifikacii ss 
         JOIN Nomenklatura n ON n.id = ss.material_id 
         WHERE ss.specification_id = 1)
        +
        (SELECT SUM(os.quantity * n.price) 
         FROM Operaciya_specifikacii os 
         JOIN Nomenklatura n ON n.id = os.operation_id 
         WHERE os.specification_id = 1)
    ), 2) AS polnaya_stoimost_proizvodstva
FROM Zakaz_pokupateley zp
JOIN Pozicii_zakaza_pokupatelya p ON p.order_id = zp.id;

-- 3) Проверка данных
SELECT COUNT(*) AS kontragentov FROM Kontragenty;
SELECT * FROM Nomenklatura WHERE type = 'Продукция';
