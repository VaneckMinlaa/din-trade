-- Schéma initial du service tariff
-- Données de référence communes à toutes les entreprises (pas de company_id),
-- historisées : une nouvelle version de barème ne modifie jamais l'ancienne (RG-23).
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

-- Patron outbox (ADR 0003) : une ligne par événement, écrite dans la même transaction
-- que la donnée. Les colonnes reprennent l'enveloppe DomainEvent (chapitre 25).
CREATE TABLE outbox_event (
    id UUID PRIMARY KEY,
    company_id UUID,
    aggregate_id UUID NOT NULL,
    type VARCHAR(80) NOT NULL,
    schema_version INTEGER NOT NULL DEFAULT 1,
    payload JSONB NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    published_at TIMESTAMPTZ
);
CREATE INDEX idx_outbox_unpublished ON outbox_event(created_at) WHERE published_at IS NULL;
