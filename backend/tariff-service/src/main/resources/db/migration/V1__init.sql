-- Schéma initial du service tariff
CREATE TABLE country (
    code CHAR(2) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    state_party BOOLEAN NOT NULL,
    ldc BOOLEAN NOT NULL,
    currency CHAR(3) NOT NULL
);
CREATE TABLE hs_code (
    code VARCHAR(12) PRIMARY KEY,
    label VARCHAR(500) NOT NULL,
    hs_version VARCHAR(10) NOT NULL
);
CREATE TABLE tariff_line (
    id UUID PRIMARY KEY,
    hs_code VARCHAR(12) NOT NULL,
    importer_country CHAR(2) NOT NULL REFERENCES country(code),
    year INTEGER NOT NULL,
    category VARCHAR(20) NOT NULL,
    afcfta_rate NUMERIC(7,4) NOT NULL,
    mfn_rate NUMERIC(7,4) NOT NULL,
    source VARCHAR(200) NOT NULL,
    imported_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    schedule_version INTEGER NOT NULL
);
CREATE UNIQUE INDEX uq_tariff_line ON tariff_line(hs_code, importer_country, year, schedule_version);
