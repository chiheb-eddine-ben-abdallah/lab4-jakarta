package com.course.catalog.web;

import com.course.catalog.service.CartService;
import com.course.catalog.service.ProductService;
import jakarta.inject.Inject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet({"/cart", "/cart/add", "/cart/remove"})
public class CartServlet extends HttpServlet {
    @Inject
    private CartService cartService;

    @Inject
    private ProductService productService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setAttribute("cart", cartService.getItems());
        req.getRequestDispatcher("/WEB-INF/views/cart.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String path = req.getServletPath();
        String productIdParam = req.getParameter("productId");
        Long productId = null;
        if (productIdParam != null && !productIdParam.isBlank()) {
            try {
                productId = Long.valueOf(productIdParam.trim());
            } catch (NumberFormatException ignored) {
                // Ignore malformed productId and redirect back to cart.
            }
        }

        if (productId != null) {
            if ("/cart/remove".equals(path)) {
                cartService.removeItem(productId);
            } else if ("/cart/add".equals(path)) {
                cartService.addItem(productService.getProduct(productId));
            }
        }

        resp.sendRedirect(req.getContextPath() + "/cart");
    }
}
