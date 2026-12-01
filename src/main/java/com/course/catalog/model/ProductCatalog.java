package com.course.catalog.model;

import java.util.List;

public class ProductCatalog {

    private static final String MODEL_CDN =
            "https://cdn.jsdelivr.net/gh/KhronosGroup/glTF-Sample-Assets@main/Models/";

    private static final List<ProductDTO> PRODUCTS = List.of(
            new ProductDTO(
                    1L,
                    "Field 35mm Camera",
                    "Electronics",
                    349.00,
                    "A compact rangefinder rebuilt around a 35mm f/2 lens. Brushed aluminium body, "
                            + "quiet leaf shutter, and a bright optical viewfinder.",
                    MODEL_CDN + "AntiqueCamera/glTF-Binary/AntiqueCamera.glb"
            ),
            new ProductDTO(
                    2L,
                    "Studio Bookshelf Speaker",
                    "Electronics",
                    189.00,
                    "A two-way speaker in a hand-finished cabinet. Warm midrange, controlled bass, "
                            + "and a front port that tolerates close placement.",
                    MODEL_CDN + "BoomBox/glTF-Binary/BoomBox.glb"
            ),
            new ProductDTO(
                    3L,
                    "Trail Runner GT",
                    "Footwear",
                    168.00,
                    "A lightweight daily trainer with a knit upper and a responsive foam midsole. "
                            + "Built for road miles and packed gravel.",
                    MODEL_CDN + "MaterialsVariantsShoe/glTF-Binary/MaterialsVariantsShoe.glb"
            ),
            new ProductDTO(
                    4L,
                    "Woven Lounge Chair",
                    "Home",
                    640.00,
                    "A low lounge chair in solid ash with a hand-woven paper-cord seat. "
                            + "Designed to be repaired rather than replaced.",
                    MODEL_CDN + "SheenChair/glTF-Binary/SheenChair.glb"
            ),
            new ProductDTO(
                    5L,
                    "Velvet Two-Seat Sofa",
                    "Home",
                    1290.00,
                    "A deep two-seat sofa in cotton velvet. Solid beech frame, feather-wrapped "
                            + "cushions, and a seat height that suits long evenings.",
                    MODEL_CDN + "GlamVelvetSofa/glTF-Binary/GlamVelvetSofa.glb"
            ),
            new ProductDTO(
                    6L,
                    "Insulated Travel Bottle",
                    "Home",
                    38.00,
                    "Double-wall stainless steel with a leakproof lid. Keeps drinks cold for "
                            + "24 hours or hot for 12. 750 ml.",
                    MODEL_CDN + "WaterBottle/glTF-Binary/WaterBottle.glb"
            )
    );

    public static List<ProductDTO> findAll() {
        return PRODUCTS;
    }

    public static ProductDTO findById(Long id) {
        return PRODUCTS.stream()
                .filter(p -> p.getId().equals(id))
                .findFirst()
                .orElse(null);
    }
}
