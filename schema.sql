-- База данных по ER-диаграмме
-- Таблицы соответствуют: Контрагенты, Номенклатура, Спецификация,
-- Состав_спецификации, Операция_спецификации, Заказ_покупателей,
-- Позиции_заказа_покупателя, Заказы_на_производство, Позиции_заказа_производство

PRAGMA foreign_keys = ON;

CREATE TABLE Kontragenty (
    id      TEXT PRIMARY KEY NOT NULL,
    name    TEXT NOT NULL,
    inn     TEXT,
    addres  TEXT,
    phone   TEXT,
    type    TEXT
);

CREATE TABLE Nomenklatura (
    id      TEXT PRIMARY KEY NOT NULL,
    name    TEXT NOT NULL,
    unit    TEXT,
    price   REAL,
    type    TEXT  -- Продукция / Материал / Операция
);

CREATE TABLE Specifikaciya (
    id              INTEGER PRIMARY KEY AUTOINCREMENT,
    product_id      TEXT NOT NULL,
    name            TEXT,
    FOREIGN KEY (product_id) REFERENCES Nomenklatura(id)
);

CREATE TABLE Sostav_specifikacii (
    id                  INTEGER PRIMARY KEY AUTOINCREMENT,
    specification_id    INTEGER NOT NULL,
    material_id         TEXT NOT NULL,
    quantity            REAL NOT NULL,
    unit                TEXT,
    FOREIGN KEY (specification_id) REFERENCES Specifikaciya(id),
    FOREIGN KEY (material_id) REFERENCES Nomenklatura(id)
);

CREATE TABLE Operaciya_specifikacii (
    id                  INTEGER PRIMARY KEY AUTOINCREMENT,
    specification_id    INTEGER NOT NULL,
    operation_id        TEXT NOT NULL,
    time_norm           REAL,
    quantity            REAL NOT NULL,
    FOREIGN KEY (specification_id) REFERENCES Specifikaciya(id),
    FOREIGN KEY (operation_id) REFERENCES Nomenklatura(id)
);

CREATE TABLE Zakaz_pokupateley (
    id              INTEGER PRIMARY KEY AUTOINCREMENT,
    number          TEXT,
    date            TEXT,
    counterparty_id TEXT,
    executor        TEXT,
    FOREIGN KEY (counterparty_id) REFERENCES Kontragenty(id)
);

CREATE TABLE Pozicii_zakaza_pokupatelya (
    id              INTEGER PRIMARY KEY AUTOINCREMENT,
    order_id        INTEGER NOT NULL,
    nomenclature_id TEXT NOT NULL,
    quantity        REAL NOT NULL,
    price           REAL,
    discount        REAL,
    amount          REAL,
    FOREIGN KEY (order_id) REFERENCES Zakaz_pokupateley(id),
    FOREIGN KEY (nomenclature_id) REFERENCES Nomenklatura(id)
);

CREATE TABLE Zakazy_na_proizvodstvo (
    id              INTEGER PRIMARY KEY AUTOINCREMENT,
    number          TEXT,
    date            TEXT,
    launch_date     TEXT,
    department      TEXT
);

CREATE TABLE Pozicii_zakaza_proizvodstvo (
    id                      INTEGER PRIMARY KEY AUTOINCREMENT,
    production_order_id     INTEGER NOT NULL,
    nomenclature_id         TEXT NOT NULL,
    quantity                REAL NOT NULL,
    unit                    TEXT,
    FOREIGN KEY (production_order_id) REFERENCES Zakazy_na_proizvodstvo(id),
    FOREIGN KEY (nomenclature_id) REFERENCES Nomenklatura(id)
);
