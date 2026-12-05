-- Schéma initial du service origin
CREATE TABLE origin_rule (
    id UUID PRIMARY KEY,
    hs_code VARCHAR(12) NOT NULL,
    criterion_type VARCHAR(30) NOT NULL,
    threshold NUMERIC(7,4),
    legal_text TEXT,
    version INTEGER NOT NULL,
    effective_from DATE NOT NULL
);
CREATE TABLE origin_assessment (
    id UUID PRIMARY KEY,
    company_id UUID NOT NULL,
    product_id UUID NOT NULL,
    rule_id UUID REFERENCES origin_rule(id),
    value_added_pct NUMERIC(7,4),
    verdict VARCHAR(20) NOT NULL,
    valid_until DATE,
    payload_json JSONB,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX idx_assessment_product ON origin_assessment(product_id, valid_until);

CREATE TABLE outbox_event (
    id UUID PRIMARY KEY,
    aggregate_id UUID NOT NULL,
    type VARCHAR(80) NOT NULL,
    payload JSONB NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    published_at TIMESTAMPTZ
);
CREATE INDEX idx_outbox_unpublished ON outbox_event(created_at) WHERE published_at IS NULL;
