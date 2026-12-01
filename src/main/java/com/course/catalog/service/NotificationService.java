package com.course.catalog.service;

import jakarta.ejb.Singleton;
import java.time.LocalDateTime;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Deque;
import java.util.List;

/**
 * Application-wide notification service.
 *
 * <p>The {@link Singleton} scope guarantees one shared instance for every
 * user, so the confirmation history survives between different sessions.</p>
 */
@Singleton
public class NotificationService {

    private static final int MAX_RECENT_CONFIRMATIONS = 5;

    /**
     * Immutable entry stored in the recent-confirmation history.
     */
    public record OrderConfirmation(String customerName, LocalDateTime timestamp) {
    }

    private final Deque<OrderConfirmation> recentConfirmations = new ArrayDeque<>();

    /**
     * Logs an order confirmation and records it in the bounded history.
     * Synchronized because the singleton is accessed by concurrent checkouts.
     */
    public synchronized void logOrderConfirmation(String customerName) {
        System.out.println("[NOTIFY] Order confirmed for: " + customerName);

        if (recentConfirmations.size() >= MAX_RECENT_CONFIRMATIONS) {
            recentConfirmations.removeFirst();
        }
        recentConfirmations.addLast(new OrderConfirmation(customerName, LocalDateTime.now()));
    }

    /**
     * Returns a snapshot of the last five confirmations, oldest first.
     * The returned list is unmodifiable so callers cannot mutate shared state.
     */
    public synchronized List<OrderConfirmation> getRecentConfirmations() {
        return Collections.unmodifiableList(new ArrayList<>(recentConfirmations));
    }
}
