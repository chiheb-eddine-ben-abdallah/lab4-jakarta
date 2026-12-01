package com.course.catalog.service;

import jakarta.ejb.Stateless;
import jakarta.inject.Inject;
import java.math.BigDecimal;
import java.math.RoundingMode;

/**
 * Stateless service that owns promotional pricing rules.
 *
 * <p>This responsibility is deliberately kept out of {@link CartService}
 * (Single Responsibility Principle): {@code CartService} only tracks which
 * items belong to the current user's cart, while this service calculates
 * pricing. Keeping the 10% discount rule here means promotions can change
 * or grow independently without coupling pricing logic to session state.</p>
 */
@Stateless
public class PromotionService {

    /** Flat discount applied to the cart subtotal. */
    public static final BigDecimal DISCOUNT_RATE = new BigDecimal("0.10");

    @Inject
    private CartService cartService;

    /**
     * Sums the price of every item currently in the cart.
     */
    public BigDecimal calculateSubtotal() {
        return cartService.getItems().stream()
                .map(item -> BigDecimal.valueOf(item.getPrice()))
                .reduce(BigDecimal.ZERO, BigDecimal::add)
                .setScale(2, RoundingMode.HALF_UP);
    }

    /**
     * Returns the amount removed by the 10% promotion.
     */
    public BigDecimal calculateDiscount() {
        return calculateSubtotal()
                .multiply(DISCOUNT_RATE)
                .setScale(2, RoundingMode.HALF_UP);
    }

    /**
     * Returns the cart total after the flat 10% discount.
     */
    public BigDecimal calculateDiscountedTotal() {
        return calculateSubtotal()
                .subtract(calculateDiscount())
                .setScale(2, RoundingMode.HALF_UP);
    }
}
