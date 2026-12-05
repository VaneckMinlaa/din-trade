-- Schéma initial du service document
-- Un document archivé n'est jamais modifié (empreinte SHA-256, conservation 5 ans, RG-09) :
-- « version » est ici le numéro de version du document, pas un verrou optimiste.
CREATE TABLE document (
    id UUID PRIMARY KEY,
    company_id UUID NOT NULL,
    order_id UUID NOT NULL,
    type VARCHAR(30) NOT NULL,
    version INTEGER NOT NULL,
    storage_url VARCHAR(500) NOT NULL,
    sha256 CHAR(64) NOT NULL,
    retain_until DATE NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    created_by VARCHAR(64),
    CONSTRAINT uq_document_version UNIQUE (order_id, type, version)
);
CREATE INDEX idx_document_company ON document(company_id);
-- États : à préparer, préparé, déposé, obtenu ou refusé, archivé (RG-08).
CREATE TABLE certificate_file (
    id UUID PRIMARY KEY,
    company_id UUID NOT NULL,
    order_id UUID NOT NULL UNIQUE,
    status VARCHAR(20) NOT NULL,
    official_no VARCHAR(80),
    issued_at DATE,
    authority VARCHAR(200),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    created_by VARCHAR(64),
    updated_at TIMESTAMPTZ,
    updated_by VARCHAR(64),
    version INTEGER NOT NULL DEFAULT 0
);
CREATE INDEX idx_certificate_file_company ON certificate_file(company_id);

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
