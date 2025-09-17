package com.ecommerce.servlet.user;

import com.ecommerce.dao.ProductDAO;
import com.ecommerce.model.Product;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

public class ProductListServlet extends HttpServlet {
    private ProductDAO productDAO;
    
    @Override
    public void init() throws ServletException {
        productDAO = new ProductDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        System.out.println("🛍️ ProductListServlet - Loading products page");
        
        try {
            List<Product> products = productDAO.getAllProducts();
            request.setAttribute("products", products);
            
            System.out.println("✅ Successfully loaded " + products.size() + " products");
            request.getRequestDispatcher("/user/products.jsp").forward(request, response);
            
        } catch (Exception e) {
            System.out.println("❌ Error in ProductListServlet: " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("error", "Unable to load products. Please try again.");
            request.getRequestDispatcher("/user/products.jsp").forward(request, response);
        }
    }
}
