package com.course.catalog.service;

import com.course.catalog.model.Customer;
import com.course.catalog.model.Order;
import com.course.catalog.model.OrderItem;
import com.course.catalog.model.Product;
import com.course.catalog.model.ProductDTO;
import com.course.catalog.repository.OrderRepository;
import com.course.catalog.repository.ProductRepository;
import jakarta.ejb.Stateless;
import jakarta.inject.Inject;
import jakarta.transaction.Transactional;
import java.util.ArrayList;
import java.util.List;

@Stateless
public class OrderService {

    @Inject
    private NotificationService notificationService;

    @Inject
    private CartService cartService;

    @Inject
    private OrderRepository orderRepository;

    @Inject
    private ProductRepository productRepository;

    @Transactional
    public void createOrder(String name, String email, String address) {
        // Guard first: an empty cart aborts the transaction before any
        // notification is recorded or logged.
        if (cartService.getItems() == null || cartService.getItems().isEmpty()) {
            throw new IllegalStateException("Cannot checkout with an empty cart");
        }

        Customer customer = new Customer();
        customer.setName(name);
        customer.setEmail(email);

        Order order = new Order();
        order.setCustomer(customer);

        List<OrderItem> orderItems = new ArrayList<>();
        for (ProductDTO dto : cartService.getItems()) {
            Product product = productRepository.findById(dto.getId());
            if (product != null) {
                OrderItem item = new OrderItem();
                item.setOrder(order);
                item.setProduct(product);
                item.setQuantity(1);
                orderItems.add(item);
            }
        }
        order.setItems(orderItems);

        orderRepository.save(order);
        notificationService.logOrderConfirmation(name);
        cartService.clear();
    }
}
