package com.dintrade.common.money;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

import java.math.BigDecimal;
import org.junit.jupiter.api.Test;

class MoneyTest {

    @Test
    void additionneDesMontantsDeMemeDevise() {
        Money total = Money.of("1000.10", "XOF").add(Money.of("0.20", "XOF"));
        assertThat(total.amount()).isEqualByComparingTo("1000.30");
        assertThat(total.currency()).isEqualTo("XOF");
    }

    @Test
    void refuseDeMelangerLesDevises() {
        assertThatThrownBy(() -> Money.of("10", "XOF").add(Money.of("10", "GHS")))
            .isInstanceOf(IllegalArgumentException.class);
    }

    @Test
    void convertitAvecUnTaux() {
        Money ghs = Money.of("1000", "XOF").convert(new BigDecimal("0.0245"), "GHS");
        assertThat(ghs.amount()).isEqualByComparingTo("24.5");
        assertThat(ghs.currency()).isEqualTo("GHS");
    }
}
