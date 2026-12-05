package com.dintrade.common.events;

import java.time.Instant;
import java.util.UUID;

/**
 * Enveloppe commune des événements métier publiés sur Kafka (chapitre 25 du cahier).
 */
public record DomainEvent<T>(
        UUID eventId,
        String type,
        int schemaVersion,
        UUID companyId,
        UUID aggregateId,
        Instant occurredAt,
        T payload) {

    public static <T> DomainEvent<T> of(String type, UUID companyId, UUID aggregateId, T payload) {
        return new DomainEvent<>(UUID.randomUUID(), type, 1, companyId, aggregateId, Instant.now(), payload);
    }
}
