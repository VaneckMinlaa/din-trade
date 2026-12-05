-- Schéma initial du service order
CREATE TABLE customer (
    id UUID PRIMARY KEY,
    company_id UUID NOT NULL,
    legal_name VARCHAR(200) NOT NULL,
    country_code CHAR(2) NOT NULL,
    currency CHAR(3) NOT NULL
);
CREATE TABLE customer_order (
    id UUID PRIMARY KEY,
    company_id UUID NOT NULL,
    number VARCHAR(20) NOT NULL,
    customer_id UUID NOT NULL REFERENCES customer(id),
    status VARCHAR(30) NOT NULL,
    incoterm VARCHAR(3),
    currency CHAR(3) NOT NULL,
    locked_rate NUMERIC(19,8),
    total NUMERIC(19,4),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    version INTEGER NOT NULL DEFAULT 0,
    CONSTRAINT uq_order_number UNIQUE (company_id, number)
);
CREATE TABLE order_line (
    id UUID PRIMARY KEY,
    order_id UUID NOT NULL REFERENCES customer_order(id),
    product_id UUID NOT NULL,
    quantity NUMERIC(19,4) NOT NULL,
    unit_price NUMERIC(19,4) NOT NULL,
    estimated_duty NUMERIC(19,4)
);
CREATE TABLE invoice (
    id UUID PRIMARY KEY,
    order_id UUID NOT NULL REFERENCES customer_order(id),
    number VARCHAR(20) NOT NULL,
    issued_at TIMESTAMPTZ NOT NULL,
    amount NUMERIC(19,4) NOT NULL,
    currency CHAR(3) NOT NULL,
    balance NUMERIC(19,4) NOT NULL
);

CREATE TABLE outbox_event (
    id UUID PRIMARY KEY,
    aggregate_id UUID NOT NULL,
    type VARCHAR(80) NOT NULL,
    payload JSONB NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    published_at TIMESTAMPTZ
);
CREATE INDEX idx_outbox_unpublished ON outbox_event(created_at) WHERE published_at IS NULL;
