package com.course.catalog.service;

import com.course.catalog.model.Product;
import com.course.catalog.model.ProductDTO;
import com.course.catalog.repository.ProductRepository;
import jakarta.ejb.Stateless;
import jakarta.inject.Inject;
import java.util.Collections;
import java.util.List;

@Stateless
public class ProductService {

    @Inject
    private ProductRepository productRepository;

    public List<ProductDTO> getAllProducts() {
        return productRepository.findAll().stream()
                .map(p -> toDTO(p, false))
                .toList();
    }

    public List<ProductDTO> getByCategory(String category) {
        return productRepository.findByCategory(category).stream()
                .map(p -> toDTO(p, false))
                .toList();
    }

    public ProductDTO getProduct(Long id) {
        Product product = productRepository.findById(id);
        return product != null ? toDTO(product, true) : null;
    }

    public List<ProductDTO> getProductsBelowPrice(Double maxPrice) {
        return productRepository.findByPriceBelow(maxPrice).stream()
                .map(p -> toDTO(p, false))
                .toList();
    }

    private ProductDTO toDTO(Product product, boolean includeReviews) {
        return new ProductDTO(
                product.getId(),
                product.getName(),
                product.getCategory(),
                product.getPrice() != null ? product.getPrice() : 0.0,
                product.getDescription(),
                product.getModelUrl(),
                includeReviews ? product.getReviews() : Collections.emptyList()
        );
    }
}
