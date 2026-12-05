-- Schéma initial du service catalog
-- Conventions (chapitre 23.1) : UUID, colonnes d'audit, company_id sur chaque table métier.
CREATE TABLE product (
    id UUID PRIMARY KEY,
    company_id UUID NOT NULL,
    name VARCHAR(200) NOT NULL,
    hs_code VARCHAR(12),
    ex_works_price NUMERIC(19,4) NOT NULL,
    currency CHAR(3) NOT NULL,
    unit VARCHAR(20) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    created_by VARCHAR(64),
    updated_at TIMESTAMPTZ,
    updated_by VARCHAR(64),
    version INTEGER NOT NULL DEFAULT 0
);
CREATE INDEX idx_product_company ON product(company_id);
CREATE TABLE material (
    id UUID PRIMARY KEY,
    company_id UUID NOT NULL,
    label VARCHAR(200) NOT NULL,
    origin_country CHAR(2),
    supplier_id UUID,
    proof_document_id UUID,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    created_by VARCHAR(64),
    updated_at TIMESTAMPTZ,
    updated_by VARCHAR(64),
    version INTEGER NOT NULL DEFAULT 0
);
CREATE INDEX idx_material_company ON material(company_id);
-- Valeur en douane exprimée dans la devise du produit.
CREATE TABLE bom_line (
    id UUID PRIMARY KEY,
    company_id UUID NOT NULL,
    product_id UUID NOT NULL REFERENCES product(id),
    material_id UUID NOT NULL REFERENCES material(id),
    quantity NUMERIC(19,4) NOT NULL,
    customs_value NUMERIC(19,4) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    created_by VARCHAR(64),
    updated_at TIMESTAMPTZ,
    updated_by VARCHAR(64),
    version INTEGER NOT NULL DEFAULT 0
);
CREATE INDEX idx_bom_line_product ON bom_line(product_id);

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
