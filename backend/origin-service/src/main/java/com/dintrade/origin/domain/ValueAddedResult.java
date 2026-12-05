package com.dintrade.origin.domain;

import java.math.BigDecimal;

public record ValueAddedResult(BigDecimal nonOriginatingValue, BigDecimal valueAddedPct) {
}
