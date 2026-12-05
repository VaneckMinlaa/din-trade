package com.dintrade.common.money;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.Objects;

/**
 * Montant monétaire en décimal fixe (RG-24) : jamais de virgule flottante.
 * Le code devise suit la norme ISO 4217 (XOF, GHS, KES...).
 */
public record Money(BigDecimal amount, String currency) {

    public static final int SCALE = 4;

    public Money {
        Objects.requireNonNull(amount, "amount");
        Objects.requireNonNull(currency, "currency");
        if (currency.length() != 3) {
            throw new IllegalArgumentException("Code devise ISO 4217 attendu : " + currency);
        }
        amount = amount.setScale(SCALE, RoundingMode.HALF_EVEN);
        currency = currency.toUpperCase();
    }

    public static Money of(String amount, String currency) {
        return new Money(new BigDecimal(amount), currency);
    }

    public Money add(Money other) {
        requireSameCurrency(other);
        return new Money(amount.add(other.amount), currency);
    }

    public Money subtract(Money other) {
        requireSameCurrency(other);
        return new Money(amount.subtract(other.amount), currency);
    }

    /** Convertit avec un taux exprimé en unités de la devise cible pour 1 unité de la devise source. */
    public Money convert(BigDecimal rate, String targetCurrency) {
        return new Money(amount.multiply(rate), targetCurrency);
    }

    private void requireSameCurrency(Money other) {
        if (!currency.equals(other.currency)) {
            throw new IllegalArgumentException("Devises différentes : " + currency + " / " + other.currency);
        }
    }
}
