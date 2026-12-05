package com.dintrade.origin.domain;

import java.math.BigDecimal;

/**
 * Matière entrant dans la nomenclature d'un produit.
 *
 * @param label           libellé
 * @param originCountry   code pays ISO 3166 de l'origine, ou null si inconnu (RG-02)
 * @param customsValue    valeur en douane de la matière
 * @param proofProvided   justificatif d'origine joint (requis pour le cumul, RG-04)
 */
public record Material(String label, String originCountry, BigDecimal customsValue, boolean proofProvided) {
}
