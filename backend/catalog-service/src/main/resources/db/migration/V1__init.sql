-- Schéma initial du service catalog
CREATE TABLE product (
    id UUID PRIMARY KEY,
    company_id UUID NOT NULL,
    name VARCHAR(200) NOT NULL,
    hs_code VARCHAR(12),
    ex_works_price NUMERIC(19,4) NOT NULL,
    currency CHAR(3) NOT NULL,
    unit VARCHAR(20) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    version INTEGER NOT NULL DEFAULT 0
);
CREATE TABLE material (
    id UUID PRIMARY KEY,
    company_id UUID NOT NULL,
    label VARCHAR(200) NOT NULL,
    origin_country CHAR(2),
    supplier_id UUID,
    proof_document_id UUID
);
CREATE TABLE bom_line (
    id UUID PRIMARY KEY,
    product_id UUID NOT NULL REFERENCES product(id),
    material_id UUID NOT NULL REFERENCES material(id),
    quantity NUMERIC(19,4) NOT NULL,
    customs_value NUMERIC(19,4) NOT NULL
);
CREATE INDEX idx_product_company ON product(company_id);

CREATE TABLE outbox_event (
    id UUID PRIMARY KEY,
    aggregate_id UUID NOT NULL,
    type VARCHAR(80) NOT NULL,
    payload JSONB NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    published_at TIMESTAMPTZ
);
CREATE INDEX idx_outbox_unpublished ON outbox_event(created_at) WHERE published_at IS NULL;
