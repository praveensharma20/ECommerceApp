package com.ecommerce.servlet.user;

import com.ecommerce.dao.OrderDAO;
import com.ecommerce.model.*;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

public class CheckoutServlet extends HttpServlet {
    private OrderDAO orderDAO;
    
    @Override
    public void init() throws ServletException {
        orderDAO = new OrderDAO();
    }
    
    // Show checkout page
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        Cart cart = (Cart) session.getAttribute("cart");
        
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/user/login");
            return;
        }
        
        if (cart == null || cart.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/cart");
            return;
        }
        
        request.setAttribute("user", user);
        request.setAttribute("cart", cart);
        request.getRequestDispatcher("/user/checkout.jsp").forward(request, response);
    }
    
    // Process checkout
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        Cart cart = (Cart) session.getAttribute("cart");
        
        if (user == null || cart == null || cart.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/user/login");
            return;
        }
        
        try {
            // Get form data
            String shippingAddress = request.getParameter("shippingAddress");
            String billingAddress = request.getParameter("billingAddress");
            String phone = request.getParameter("phone");
            String email = request.getParameter("email");
            String paymentMethod = request.getParameter("paymentMethod");
            
            // Validation
            if (shippingAddress == null || shippingAddress.trim().isEmpty() ||
                billingAddress == null || billingAddress.trim().isEmpty() ||
                phone == null || phone.trim().isEmpty() ||
                email == null || email.trim().isEmpty()) {
                
                request.setAttribute("error", "All fields are required");
                request.setAttribute("user", user);
                request.setAttribute("cart", cart);
                request.getRequestDispatcher("/user/checkout.jsp").forward(request, response);
                return;
            }
            
            // Generate order number
            String orderNumber = generateOrderNumber();
            
            // Create order
            Order order = new Order(
                user.getId(),
                orderNumber,
                cart.getTotalPrice(),
                shippingAddress.trim(),
                billingAddress.trim(),
                phone.trim(),
                email.trim(),
                paymentMethod != null ? paymentMethod : "Cash on Delivery"
            );
            
            // ✅ FIXED: Create order items from cart (this was the problematic section)
            List<OrderItem> orderItems = new ArrayList<>();
            for (CartItem cartItem : cart.getItems()) {
                OrderItem orderItem = new OrderItem(
                    cartItem.getProductId(),
                    cartItem.getProductName(),
                    cartItem.getQuantity(),
                    cartItem.getPrice(),
                    cartItem.getTotalPrice()
                );
                orderItems.add(orderItem);
            }
            
            // Save order to database
            boolean isOrderCreated = orderDAO.createOrder(order, orderItems);
            
            if (isOrderCreated) {
                // Clear cart
                cart.clear();
                session.setAttribute("cart", cart);
                
                // Redirect to confirmation
                response.sendRedirect(request.getContextPath() + "/user/order-confirmation?orderNumber=" + orderNumber);
            } else {
                request.setAttribute("error", "Failed to place order. Please try again.");
                request.setAttribute("user", user);
                request.setAttribute("cart", cart);
                request.getRequestDispatcher("/user/checkout.jsp").forward(request, response);
            }
            
        } catch (Exception e) {
            System.out.println("❌ Checkout error: " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("error", "An error occurred during checkout: " + e.getMessage());
            request.setAttribute("user", user);
            request.setAttribute("cart", cart);
            request.getRequestDispatcher("/user/checkout.jsp").forward(request, response);
        }
    }
    
    private String generateOrderNumber() {
        SimpleDateFormat dateFormat = new SimpleDateFormat("yyyyMMddHHmmss");
        return "ORD" + dateFormat.format(new Date()) + String.valueOf((int)(Math.random() * 1000));
    }
}
