package com.dintrade.origin.domain;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.List;
import java.util.Objects;
import java.util.Set;

/**
 * Calcul de la valeur ajoutée selon l'annexe 2 de l'accord ZLECAf.
 * <p>
 * RG-03 : VA (%) = (prix sortie usine - valeur des matières non originaires) / prix sortie usine x 100.<br>
 * RG-04 : une matière d'un autre État partie est originaire si un justificatif est joint (cumul).<br>
 * RG-02 : une matière sans pays d'origine est non originaire.
 */
public class ValueAddedCalculator {

    private final Set<String> stateParties;

    public ValueAddedCalculator(Set<String> stateParties) {
        this.stateParties = Set.copyOf(Objects.requireNonNull(stateParties));
    }

    public ValueAddedResult compute(String exportCountry, BigDecimal exWorksPrice, List<Material> materials) {
        if (exWorksPrice == null || exWorksPrice.signum() <= 0) {
            throw new IllegalArgumentException("Le prix sortie usine doit être strictement positif");
        }
        BigDecimal nonOriginating = materials.stream()
            .filter(m -> !isOriginating(exportCountry, m))
            .map(Material::customsValue)
            .reduce(BigDecimal.ZERO, BigDecimal::add);
        // Troncature (et non arrondi au plus proche) : la valeur ajoutée n'est jamais surestimée,
        // sinon un produit à 39,995 % passerait un seuil de 40 % qu'il n'atteint pas.
        BigDecimal pct = exWorksPrice.subtract(nonOriginating)
            .multiply(BigDecimal.valueOf(100))
            .divide(exWorksPrice, 2, RoundingMode.DOWN);
        return new ValueAddedResult(nonOriginating, pct);
    }

    boolean isOriginating(String exportCountry, Material m) {
        if (m.originCountry() == null) {
            return false;
        }
        if (m.originCountry().equalsIgnoreCase(exportCountry)) {
            return true;
        }
        return stateParties.contains(m.originCountry().toUpperCase()) && m.proofProvided();
    }
}
