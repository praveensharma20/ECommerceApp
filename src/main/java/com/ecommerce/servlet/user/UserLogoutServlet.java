package com.ecommerce.servlet.user;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

public class UserLogoutServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        System.out.println("🔐 Logout request received");
        
        // Get the current session
        HttpSession session = request.getSession(false);
        
        if (session != null) {
            System.out.println("📊 Session ID: " + session.getId());
            
            // Clear all session attributes
            session.removeAttribute("user");
            session.removeAttribute("cart");
            
            // Invalidate the entire session
            session.invalidate();
            
            System.out.println("✅ Session invalidated successfully");
        } else {
            System.out.println("⚠️ No active session found");
        }
        
        // Redirect to login page
        response.sendRedirect(request.getContextPath() + "/user/login");
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doGet(request, response);
    }
}
