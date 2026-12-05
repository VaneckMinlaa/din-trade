-- Schéma initial du service company
-- Conventions (chapitre 23.1) : UUID, colonnes d'audit, company_id sur chaque table métier.
CREATE TABLE company (
    id UUID PRIMARY KEY,
    legal_name VARCHAR(200) NOT NULL,
    registry_no VARCHAR(80),
    tax_id VARCHAR(80),
    country_code CHAR(2) NOT NULL,
    base_currency CHAR(3) NOT NULL,
    accounting_framework VARCHAR(20) NOT NULL,
    kyb_level VARCHAR(20) NOT NULL DEFAULT 'INSCRIT',
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    created_by VARCHAR(64),
    updated_at TIMESTAMPTZ,
    updated_by VARCHAR(64),
    version INTEGER NOT NULL DEFAULT 0
);
CREATE TABLE app_user (
    id UUID PRIMARY KEY,
    company_id UUID NOT NULL REFERENCES company(id),
    keycloak_id VARCHAR(64) UNIQUE,
    email VARCHAR(200) NOT NULL,
    phone VARCHAR(30),
    roles VARCHAR(200) NOT NULL,
    mfa_enabled BOOLEAN NOT NULL DEFAULT FALSE,
    status VARCHAR(20) NOT NULL DEFAULT 'ACTIF',
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    created_by VARCHAR(64),
    updated_at TIMESTAMPTZ,
    updated_by VARCHAR(64),
    version INTEGER NOT NULL DEFAULT 0
);
CREATE INDEX idx_app_user_company ON app_user(company_id);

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
