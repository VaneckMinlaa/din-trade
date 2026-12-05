-- Schéma initial du service origin
-- Règles : données de référence versionnées. Analyses : jamais modifiées, une correction
-- crée une nouvelle analyse (RG-06), d'où l'absence de colonnes updated_*.
CREATE TABLE origin_rule (
    id UUID PRIMARY KEY,
    hs_code VARCHAR(12) NOT NULL,
    criterion_type VARCHAR(30) NOT NULL,
    threshold NUMERIC(7,4),
    legal_text TEXT,
    version INTEGER NOT NULL,
    effective_from DATE NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT uq_origin_rule_version UNIQUE (hs_code, version)
);
CREATE TABLE origin_assessment (
    id UUID PRIMARY KEY,
    company_id UUID NOT NULL,
    product_id UUID NOT NULL,
    rule_id UUID REFERENCES origin_rule(id),
    previous_assessment_id UUID REFERENCES origin_assessment(id),
    value_added_pct NUMERIC(7,4),
    verdict VARCHAR(20) NOT NULL,
    valid_until DATE,
    payload_json JSONB,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    created_by VARCHAR(64)
);
CREATE INDEX idx_assessment_product ON origin_assessment(product_id, valid_until);
CREATE INDEX idx_assessment_company ON origin_assessment(company_id);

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
