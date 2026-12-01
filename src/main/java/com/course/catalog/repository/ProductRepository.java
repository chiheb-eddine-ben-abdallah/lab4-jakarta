package com.course.catalog.repository;

import com.course.catalog.model.Product;
import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import java.util.List;

@Stateless
public class ProductRepository {

    @PersistenceContext(unitName = "catalogPU")
    private EntityManager em;

    public Product findById(Long id) {
        return em.createQuery(
                        "SELECT p FROM Product p LEFT JOIN FETCH p.reviews WHERE p.id = :id",
                        Product.class)
                .setParameter("id", id)
                .getResultStream()
                .findFirst()
                .orElse(null);
    }

    public List<Product> findAll() {
        return em.createQuery("SELECT p FROM Product p", Product.class)
                .getResultList();
    }

    public List<Product> findByCategory(String category) {
        return em.createQuery(
                        "SELECT p FROM Product p WHERE p.category = :category",
                        Product.class)
                .setParameter("category", category)
                .getResultList();
    }

    public List<Product> findByPriceBelow(Double maxPrice) {
        return em.createQuery(
                        "SELECT p FROM Product p WHERE p.price < :maxPrice",
                        Product.class)
                .setParameter("maxPrice", maxPrice)
                .getResultList();
    }

    public void save(Product product) {
        em.persist(product);
    }
}
