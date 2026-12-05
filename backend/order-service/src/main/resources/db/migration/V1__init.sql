-- Schéma initial du service order
-- Conventions (chapitre 23.1) : UUID, colonnes d'audit, company_id sur chaque table métier.
CREATE TABLE customer (
    id UUID PRIMARY KEY,
    company_id UUID NOT NULL,
    legal_name VARCHAR(200) NOT NULL,
    country_code CHAR(2) NOT NULL,
    currency CHAR(3) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    created_by VARCHAR(64),
    updated_at TIMESTAMPTZ,
    updated_by VARCHAR(64),
    version INTEGER NOT NULL DEFAULT 0
);
CREATE INDEX idx_customer_company ON customer(company_id);
-- Numéro EXP-AAAA-NNNN unique par entreprise (RG-12) ; taux, date et source figés
-- à la confirmation (RG-10).
CREATE TABLE customer_order (
    id UUID PRIMARY KEY,
    company_id UUID NOT NULL,
    number VARCHAR(20) NOT NULL,
    customer_id UUID NOT NULL REFERENCES customer(id),
    status VARCHAR(30) NOT NULL,
    incoterm VARCHAR(3),
    currency CHAR(3) NOT NULL,
    locked_rate NUMERIC(19,8),
    locked_rate_date DATE,
    locked_rate_source VARCHAR(100),
    total NUMERIC(19,4),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    created_by VARCHAR(64),
    updated_at TIMESTAMPTZ,
    updated_by VARCHAR(64),
    version INTEGER NOT NULL DEFAULT 0,
    CONSTRAINT uq_order_number UNIQUE (company_id, number)
);
CREATE TABLE order_line (
    id UUID PRIMARY KEY,
    company_id UUID NOT NULL,
    order_id UUID NOT NULL REFERENCES customer_order(id),
    product_id UUID NOT NULL,
    quantity NUMERIC(19,4) NOT NULL,
    unit_price NUMERIC(19,4) NOT NULL,
    estimated_duty NUMERIC(19,4),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    created_by VARCHAR(64),
    updated_at TIMESTAMPTZ,
    updated_by VARCHAR(64),
    version INTEGER NOT NULL DEFAULT 0
);
CREATE INDEX idx_order_line_order ON order_line(order_id);
CREATE TABLE invoice (
    id UUID PRIMARY KEY,
    company_id UUID NOT NULL,
    order_id UUID NOT NULL REFERENCES customer_order(id),
    number VARCHAR(20) NOT NULL,
    issued_at TIMESTAMPTZ NOT NULL,
    amount NUMERIC(19,4) NOT NULL,
    currency CHAR(3) NOT NULL,
    balance NUMERIC(19,4) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    created_by VARCHAR(64),
    updated_at TIMESTAMPTZ,
    updated_by VARCHAR(64),
    version INTEGER NOT NULL DEFAULT 0,
    CONSTRAINT uq_invoice_number UNIQUE (company_id, number)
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
