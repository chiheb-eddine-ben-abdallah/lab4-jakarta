package com.course.catalog.service;

import com.course.catalog.model.ProductCatalog;
import com.course.catalog.model.ProductDTO;
import org.junit.jupiter.api.Test;

import java.lang.reflect.Field;
import java.math.BigDecimal;
import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

class ServiceLayerTest {

    private static void inject(Object target, String fieldName, Object value) throws Exception {
        Field field = target.getClass().getDeclaredField(fieldName);
        field.setAccessible(true);
        field.set(target, value);
    }

    @Test
    void productServiceFiltersCaseInsensitivelyAndFindsById() {
        ProductService productService = new ProductService();

        assertFalse(productService.getAllProducts().isEmpty());

        List<ProductDTO> electronics = productService.getByCategory("electronics");
        assertFalse(electronics.isEmpty());
        assertTrue(electronics.stream()
                .allMatch(p -> p.getCategory().equalsIgnoreCase("Electronics")));

        ProductDTO first = electronics.get(0);
        assertEquals(first.getId(), productService.getProduct(first.getId()).getId());
    }

    @Test
    void cartServiceAddsRemovesAndClearsItems() {
        CartService cartService = new CartService();
        ProductDTO product = ProductCatalog.findById(1L);

        cartService.addItem(product);
        assertEquals(1, cartService.getItems().size());

        cartService.removeItem(product.getId());
        assertTrue(cartService.getItems().isEmpty());

        cartService.addItem(product);
        cartService.clear();
        assertTrue(cartService.getItems().isEmpty());
    }

    @Test
    void promotionServiceAppliesTenPercentDiscount() throws Exception {
        CartService cartService = new CartService();
        cartService.addItem(new ProductDTO(1L, "Item A", "Test", 60.00));
        cartService.addItem(new ProductDTO(2L, "Item B", "Test", 40.00));

        PromotionService promotionService = new PromotionService();
        inject(promotionService, "cartService", cartService);

        assertEquals(new BigDecimal("100.00"), promotionService.calculateSubtotal());
        assertEquals(new BigDecimal("10.00"), promotionService.calculateDiscount());
        assertEquals(new BigDecimal("90.00"), promotionService.calculateDiscountedTotal());
    }

    @Test
    void notificationServiceKeepsLastFiveConfirmations() {
        NotificationService notificationService = new NotificationService();
        for (int i = 1; i <= 7; i++) {
            notificationService.logOrderConfirmation("Customer " + i);
        }

        List<NotificationService.OrderConfirmation> history =
                notificationService.getRecentConfirmations();

        assertEquals(5, history.size());
        assertEquals("Customer 3", history.get(0).customerName());
        assertEquals("Customer 7", history.get(4).customerName());
        assertNotNull(history.get(4).timestamp());
        assertThrows(UnsupportedOperationException.class,
                () -> history.add(new NotificationService.OrderConfirmation("X", null)));
    }

    @Test
    void orderServiceRejectsEmptyCartWithoutNotifying() throws Exception {
        CartService cartService = new CartService();
        NotificationService notificationService = new NotificationService();
        OrderService orderService = new OrderService();
        inject(orderService, "cartService", cartService);
        inject(orderService, "notificationService", notificationService);

        IllegalStateException ex = assertThrows(IllegalStateException.class,
                () -> orderService.createOrder("Alice", "alice@example.com", "123 Main St"));

        assertEquals("Cannot checkout with an empty cart", ex.getMessage());
        assertTrue(notificationService.getRecentConfirmations().isEmpty());
    }

    @Test
    void orderServiceNotifiesAndClearsNonEmptyCart() throws Exception {
        CartService cartService = new CartService();
        cartService.addItem(ProductCatalog.findById(1L));

        NotificationService notificationService = new NotificationService();
        OrderService orderService = new OrderService();
        inject(orderService, "cartService", cartService);
        inject(orderService, "notificationService", notificationService);

        orderService.createOrder("Alice", "alice@example.com", "123 Main St");

        assertEquals(1, notificationService.getRecentConfirmations().size());
        assertEquals("Alice",
                notificationService.getRecentConfirmations().get(0).customerName());
        assertTrue(cartService.getItems().isEmpty());
    }
}
