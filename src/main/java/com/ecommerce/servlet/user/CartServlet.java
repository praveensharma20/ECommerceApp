
package com.ecommerce.servlet.user;

import com.ecommerce.dao.ProductDAO;
import com.ecommerce.model.Cart;
import com.ecommerce.model.CartItem;
import com.ecommerce.model.Product;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

public class CartServlet extends HttpServlet {
	private ProductDAO productDAO;
	
	@Override
	public void init() throws ServletException {
		productDAO = new ProductDAO();
	}
	
	// Handle GET requests - Show cart page
	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		
		HttpSession session = request.getSession();
		Cart cart = (Cart) session.getAttribute("cart");
		
		if (cart == null) {
			cart = new Cart();
			session.setAttribute("cart", cart);
		}
		
		request.setAttribute("cart", cart);
		request.getRequestDispatcher("/user/cart.jsp").forward(request, response);
	}
	
	// Handle POST requests - Add/Update/Remove items
	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		
		String action = request.getParameter("action");
		HttpSession session = request.getSession();
		Cart cart = (Cart) session.getAttribute("cart");
		
		if (cart == null) {
			cart = new Cart();
			session.setAttribute("cart", cart);
		}
		
		try {
			if ("add".equals(action)) {
				// Add item to cart
				int productId = Integer.parseInt(request.getParameter("productId"));
				int quantity = 1; // Default quantity
				
				if (request.getParameter("quantity") != null) {
					quantity = Integer.parseInt(request.getParameter("quantity"));
				}
				
				Product product = productDAO.getProductById(productId);
				
				if (product != null && product.getStockQuantity() > 0) {
					CartItem cartItem = new CartItem(
							product.getId(),
							product.getName(),
							product.getPrice(),
							quantity,
							product.getImageUrl()
							);
					
					cart.addItem(cartItem);
					session.setAttribute("cart", cart);
					
					System.out.println("✅ Added to cart: " + product.getName() + " (Qty: " + quantity + ")");
					request.setAttribute("success", "Product added to cart successfully!");
				} else {
					request.setAttribute("error", "Product not available or out of stock!");
				}
				
				// Redirect back to products page
				response.sendRedirect(request.getContextPath() + "/products");
				
			} else if ("update".equals(action)) {
				// Update item quantity
				int productId = Integer.parseInt(request.getParameter("productId"));
				int quantity = Integer.parseInt(request.getParameter("quantity"));
				
				cart.updateQuantity(productId, quantity);
				session.setAttribute("cart", cart);
				
				response.sendRedirect(request.getContextPath() + "/cart");
				
			} else if ("remove".equals(action)) {
				// Remove item from cart
				int productId = Integer.parseInt(request.getParameter("productId"));
				cart.removeItem(productId);
				session.setAttribute("cart", cart);
				
				response.sendRedirect(request.getContextPath() + "/cart");
				
			} else if ("clear".equals(action)) {
				// Clear entire cart
				cart.clear();
				session.setAttribute("cart", cart);
				
				response.sendRedirect(request.getContextPath() + "/cart");
			}
			
		} catch (Exception e) {
			System.out.println("❌ Error in CartServlet: " + e.getMessage());
			e.printStackTrace();
			request.setAttribute("error", "An error occurred while processing your request.");
			request.getRequestDispatcher("/user/cart.jsp").forward(request, response);
		}
	}
}