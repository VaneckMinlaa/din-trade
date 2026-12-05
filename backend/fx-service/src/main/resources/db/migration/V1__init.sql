-- Schéma initial du service fx
CREATE TABLE fx_rate (
    base CHAR(3) NOT NULL,
    quote CHAR(3) NOT NULL,
    rate_date DATE NOT NULL,
    rate NUMERIC(19,8) NOT NULL,
    source VARCHAR(100) NOT NULL,
    PRIMARY KEY (base, quote, rate_date)
);
