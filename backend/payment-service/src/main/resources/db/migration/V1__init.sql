-- Schéma initial du service payment
-- Conventions (chapitre 23.1) : UUID, colonnes d'audit, company_id sur chaque table métier.
CREATE TABLE payment (
    id UUID PRIMARY KEY,
    company_id UUID NOT NULL,
    invoice_id UUID NOT NULL,
    channel VARCHAR(20) NOT NULL,
    provider_ref VARCHAR(120),
    idempotency_key VARCHAR(80) NOT NULL UNIQUE,
    amount NUMERIC(19,4) NOT NULL,
    currency CHAR(3) NOT NULL,
    status VARCHAR(20) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    created_by VARCHAR(64),
    updated_at TIMESTAMPTZ,
    updated_by VARCHAR(64),
    version INTEGER NOT NULL DEFAULT 0
);
CREATE INDEX idx_payment_company ON payment(company_id);
-- Notifications brutes des prestataires. L'unicité (provider, provider_event_id) écarte
-- les notifications reçues en double (RG-15).
CREATE TABLE provider_event (
    id UUID PRIMARY KEY,
    provider VARCHAR(30) NOT NULL,
    provider_event_id VARCHAR(120) NOT NULL,
    payment_id UUID REFERENCES payment(id),
    payload JSONB NOT NULL,
    signature_valid BOOLEAN NOT NULL,
    received_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT uq_provider_event UNIQUE (provider, provider_event_id)
);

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

-- Événements Kafka déjà traités : rend les consommateurs idempotents (chapitre 25).
CREATE TABLE processed_event (
    event_id UUID PRIMARY KEY,
    type VARCHAR(80) NOT NULL,
    processed_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
