package com.course.catalog.web;

import com.course.catalog.service.OrderService;
import jakarta.ejb.EJBException;
import jakarta.inject.Inject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {
    @Inject
    private OrderService orderService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/views/checkout.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String address = req.getParameter("address");

        try {
            orderService.createOrder(name, email, address);
            req.setAttribute("confirmationName", name);
        } catch (EJBException ex) {
            // The EJB container wraps the unchecked guard exception after
            // rolling the transaction back, so unwrap it for the view.
            req.setAttribute("error", guardMessage(ex.getCause()));
        } catch (IllegalStateException ex) {
            // Also support direct (non-proxied) calls, e.g. in unit tests.
            req.setAttribute("error", ex.getMessage());
        }

        req.getRequestDispatcher("/WEB-INF/views/checkout.jsp").forward(req, resp);
    }

    private String guardMessage(Throwable cause) {
        if (cause instanceof IllegalStateException && cause.getMessage() != null) {
            return cause.getMessage();
        }
        return "Checkout could not be completed.";
    }
}
