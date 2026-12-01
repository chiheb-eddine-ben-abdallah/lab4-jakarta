package com.course.catalog.model;

import java.io.Serializable;
import java.util.Collections;
import java.util.List;

public class ProductDTO implements Serializable {
    private static final long serialVersionUID = 1L;

    private final Long id;
    private final String name;
    private final String category;
    private final double price;
    private final String description;
    private final String modelUrl;
    private final List<Review> reviews;

    public ProductDTO(Long id, String name, String category, double price) {
        this(id, name, category, price, null, null, Collections.emptyList());
    }

    public ProductDTO(Long id, String name, String category, double price,
                      String description, String modelUrl) {
        this(id, name, category, price, description, modelUrl, Collections.emptyList());
    }

    public ProductDTO(Long id, String name, String category, double price,
                      String description, String modelUrl, List<Review> reviews) {
        this.id = id;
        this.name = name;
        this.category = category;
        this.price = price;
        this.description = description;
        this.modelUrl = modelUrl;
        this.reviews = reviews != null ? reviews : Collections.emptyList();
    }

    public Long getId() { return id; }
    public String getName() { return name; }
    public String getCategory() { return category; }
    public double getPrice() { return price; }
    public String getDescription() { return description; }
    public String getModelUrl() { return modelUrl; }
    public List<Review> getReviews() { return reviews; }

    public boolean hasModel() {
        return modelUrl != null && !modelUrl.isBlank();
    }
}
