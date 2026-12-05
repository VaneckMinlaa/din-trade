# Montants en décimal fixe

- Statut : accepté
- Date : décembre 2026

## Contexte

Les calculs de droits, de change et de marge ne tolèrent pas les erreurs d'arrondi.

## Décision

Stocker les montants en `NUMERIC(19,4)` avec un code devise ISO 4217 et les manipuler via la classe `Money` (BigDecimal).

## Conséquences

Exactitude financière (ENF-12) ; interdiction de `double` et `float` pour les montants.
