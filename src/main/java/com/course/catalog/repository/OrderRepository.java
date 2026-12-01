package com.course.catalog.repository;

import com.course.catalog.model.Order;
import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import java.util.List;

@Stateless
public class OrderRepository {

    @PersistenceContext(unitName = "catalogPU")
    private EntityManager em;

    public void save(Order order) {
        if (order.getCustomer() != null && order.getCustomer().getId() == null) {
            em.persist(order.getCustomer());
        }
        em.persist(order);
    }

    public List<Order> findByCustomer(Long customerId) {
        return em.createQuery(
                        "SELECT o FROM Order o WHERE o.customer.id = :customerId",
                        Order.class)
                .setParameter("customerId", customerId)
                .getResultList();
    }
}
