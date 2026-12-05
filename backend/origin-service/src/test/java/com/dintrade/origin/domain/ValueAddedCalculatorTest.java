package com.dintrade.origin.domain;

import static org.assertj.core.api.Assertions.assertThat;

import java.math.BigDecimal;
import java.util.List;
import java.util.Set;
import org.junit.jupiter.api.Test;

/** Cas de référence du cahier des charges (section 14.2) : sirop de bissap ivoirien. */
class ValueAddedCalculatorTest {

    private final ValueAddedCalculator calculator =
        new ValueAddedCalculator(Set.of("CI", "GH", "KE", "EG", "SN", "NG", "CM", "RW", "ZA"));

    private List<Material> bissap(boolean bottleProof) {
        return List.of(
            new Material("Fleurs de bissap", "CI", new BigDecimal("150"), true),
            new Material("Sucre", "BR", new BigDecimal("180"), false),
            new Material("Bouteilles", "EG", new BigDecimal("120"), bottleProof),
            new Material("Arômes", "FR", new BigDecimal("70"), false),
            new Material("Étiquettes et bouchons", "CI", new BigDecimal("40"), true));
    }

    @Test
    void appliqueLeCumulAvecJustificatif() {
        ValueAddedResult r = calculator.compute("CI", new BigDecimal("1000"), bissap(true));
        assertThat(r.nonOriginatingValue()).isEqualByComparingTo("250");
        assertThat(r.valueAddedPct()).isEqualByComparingTo("75.00");
    }

    @Test
    void sansJustificatifLaMatiereEstNonOriginaire() {
        ValueAddedResult r = calculator.compute("CI", new BigDecimal("1000"), bissap(false));
        assertThat(r.nonOriginatingValue()).isEqualByComparingTo("370");
        assertThat(r.valueAddedPct()).isEqualByComparingTo("63.00");
    }

    @Test
    void matiereSansPaysDOrigineEstNonOriginaire() {
        ValueAddedResult r = calculator.compute("CI", new BigDecimal("100"),
            List.of(new Material("Inconnue", null, new BigDecimal("10"), true)));
        assertThat(r.valueAddedPct()).isEqualByComparingTo("90.00");
    }

    @Test
    void neSurestimeJamaisLaValeurAjouteeAuVoisinageDUnSeuil() {
        // VA exacte = 39,995 % : ne doit pas devenir 40,00 % (seuil franchi à tort).
        ValueAddedResult r = calculator.compute("CI", new BigDecimal("20000"),
            List.of(new Material("Sucre", "BR", new BigDecimal("12001"), false)));
        assertThat(r.valueAddedPct()).isEqualByComparingTo("39.99");
    }
}
