package com.ecommerce.servlet.user;

import com.ecommerce.dao.UserDAO;
import com.ecommerce.dao.DatabaseConnection;
import com.ecommerce.model.User;
import com.ecommerce.util.PasswordUtil;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

public class UserRegisterServlet extends HttpServlet {
    private UserDAO userDAO;
    
    @Override
    public void init() throws ServletException {
        userDAO = new UserDAO();
    }
    
    // Handle GET requests - Show registration form
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        request.getRequestDispatcher("/user/register.jsp").forward(request, response);
    }
    
    // Handle POST requests - Process form submission
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Get form parameters
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String password = request.getParameter("password");
        
        // Debug output
        System.out.println("🔧 Registration attempt:");
        System.out.println("Name: " + name);
        System.out.println("Email: " + email);
        System.out.println("Phone: " + phone);
        System.out.println("Password length: " + (password != null ? password.length() : 0));
        
        // Basic validation
        if (name == null || name.trim().isEmpty() ||
            email == null || email.trim().isEmpty() ||
            phone == null || phone.trim().isEmpty() ||
            password == null || password.trim().isEmpty()) {
            
            System.out.println("❌ Validation failed: Empty fields");
            request.setAttribute("error", "All fields are required");
            request.getRequestDispatcher("/user/register.jsp").forward(request, response);
            return;
        }
        
        try {
            // Test database connection first
            DatabaseConnection.testConnection();
            
            // Check if email already exists
            if (userDAO.isEmailExists(email)) {
                System.out.println("❌ Email already exists: " + email);
                request.setAttribute("error", "Email already registered. Please use a different email.");
                request.getRequestDispatcher("/user/register.jsp").forward(request, response);
                return;
            }
            
            // Hash the password
            String hashedPassword = PasswordUtil.hashPassword(password);
            System.out.println("🔒 Password hashed successfully");
            
            // Create new user object
            User user = new User(name.trim(), email.trim(), hashedPassword, phone.trim());
            
            // Save user to database
            boolean isCreated = userDAO.createUser(user);
            System.out.println("💾 User creation result: " + isCreated);
            
            if (isCreated) {
                System.out.println("✅ Registration successful for: " + email);
                request.setAttribute("success", "Registration successful! Please login with your credentials.");
                request.getRequestDispatcher("/user/login.jsp").forward(request, response);
            } else {
                System.out.println("❌ Registration failed for: " + email);
                request.setAttribute("error", "Registration failed. Please check the server logs for details.");
                request.getRequestDispatcher("/user/register.jsp").forward(request, response);
            }
            
        } catch (Exception e) {
            System.out.println("❌ Exception during registration: " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("error", "An error occurred: " + e.getMessage());
            request.getRequestDispatcher("/user/register.jsp").forward(request, response);
        }
    }
}
