package com.ecommerce.model;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

public class Cart {
    private List<CartItem> items;
    
    public Cart() {
        this.items = new ArrayList<>();
    }
    
    // Add item to cart
    public void addItem(CartItem item) {
        // Check if item already exists in cart
        for (CartItem cartItem : items) {
            if (cartItem.getProductId() == item.getProductId()) {
                // Item exists, increase quantity
                cartItem.setQuantity(cartItem.getQuantity() + item.getQuantity());
                return;
            }
        }
        // Item doesn't exist, add new item
        items.add(item);
    }
    
    // Remove item from cart
    public void removeItem(int productId) {
        items.removeIf(item -> item.getProductId() == productId);
    }
    
    // Update item quantity
    public void updateQuantity(int productId, int newQuantity) {
        for (CartItem item : items) {
            if (item.getProductId() == productId) {
                if (newQuantity <= 0) {
                    removeItem(productId);
                } else {
                    item.setQuantity(newQuantity);
                }
                break;
            }
        }
    }
    
    // Clear all items
    public void clear() {
        items.clear();
    }
    
    // Get all items
    public List<CartItem> getItems() {
        return items;
    }
    
    // Get total items count
    public int getTotalItems() {
        return items.stream().mapToInt(CartItem::getQuantity).sum();
    }
    
    // Get total price
    public BigDecimal getTotalPrice() {
        return items.stream()
                   .map(CartItem::getTotalPrice)
                   .reduce(BigDecimal.ZERO, BigDecimal::add);
    }
    
    // Check if cart is empty
    public boolean isEmpty() {
        return items.isEmpty();
    }
}
