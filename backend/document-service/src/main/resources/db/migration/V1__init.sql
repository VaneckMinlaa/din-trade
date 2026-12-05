-- Schéma initial du service document
CREATE TABLE document (
    id UUID PRIMARY KEY,
    order_id UUID NOT NULL,
    type VARCHAR(30) NOT NULL,
    version INTEGER NOT NULL,
    storage_url VARCHAR(500) NOT NULL,
    sha256 CHAR(64) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE certificate_file (
    id UUID PRIMARY KEY,
    order_id UUID NOT NULL UNIQUE,
    status VARCHAR(20) NOT NULL,
    official_no VARCHAR(80),
    issued_at DATE,
    authority VARCHAR(200)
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
