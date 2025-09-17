package com.ecommerce.servlet.user;

import com.ecommerce.dao.OrderDAO;
import com.ecommerce.model.Order;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

public class OrderConfirmationServlet extends HttpServlet {
    private OrderDAO orderDAO;
    
    @Override
    public void init() throws ServletException {
        orderDAO = new OrderDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String orderNumber = request.getParameter("orderNumber");
        
        if (orderNumber == null || orderNumber.trim().isEmpty()) {
            System.out.println("❌ No order number provided, redirecting to products");
            response.sendRedirect(request.getContextPath() + "/products");
            return;
        }
        
        try {
            System.out.println("🔍 Looking for order: " + orderNumber);
            Order order = orderDAO.getOrderByNumber(orderNumber);
            
            if (order != null) {
                System.out.println("✅ Order found: " + order.getOrderNumber());
                request.setAttribute("order", order);
                request.getRequestDispatcher("/user/order-confirmation.jsp").forward(request, response);
            } else {
                System.out.println("❌ Order not found: " + orderNumber);
                request.setAttribute("error", "Order not found");
                request.getRequestDispatcher("/user/order-confirmation.jsp").forward(request, response);
            }
            
        } catch (Exception e) {
            System.err.println("❌ Error fetching order confirmation: " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("error", "Unable to load order details");
            request.getRequestDispatcher("/user/order-confirmation.jsp").forward(request, response);
        }
    }
}
