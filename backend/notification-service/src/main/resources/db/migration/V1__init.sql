-- Schéma initial du service notification (consommateur d'événements, ne publie pas).
CREATE TABLE notification_preference (
    user_id UUID PRIMARY KEY,
    company_id UUID NOT NULL,
    email BOOLEAN NOT NULL DEFAULT TRUE,
    sms BOOLEAN NOT NULL DEFAULT FALSE,
    whatsapp BOOLEAN NOT NULL DEFAULT FALSE,
    language CHAR(2) NOT NULL DEFAULT 'fr',
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    created_by VARCHAR(64),
    updated_at TIMESTAMPTZ,
    updated_by VARCHAR(64),
    version INTEGER NOT NULL DEFAULT 0
);
CREATE TABLE notification (
    id UUID PRIMARY KEY,
    company_id UUID NOT NULL,
    user_id UUID NOT NULL,
    channel VARCHAR(20) NOT NULL,
    template VARCHAR(80) NOT NULL,
    status VARCHAR(20) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    sent_at TIMESTAMPTZ
);
CREATE INDEX idx_notification_user ON notification(user_id, created_at);

-- Événements Kafka déjà traités : rend les consommateurs idempotents (chapitre 25).
CREATE TABLE processed_event (
    event_id UUID PRIMARY KEY,
    type VARCHAR(80) NOT NULL,
    processed_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
