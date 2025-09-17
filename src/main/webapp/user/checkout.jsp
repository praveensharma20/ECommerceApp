<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Checkout - ShopEasy</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f8f9fa;
        }
        .navbar {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }
        .checkout-container {
            background: white;
            border-radius: 10px;
            padding: 30px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            margin-bottom: 20px;
        }
        .order-summary {
            background: #f8f9fa;
            border-radius: 10px;
            padding: 20px;
        }
        .form-control:focus {
            border-color: #667eea;
            box-shadow: 0 0 0 0.2rem rgba(102, 126, 234, 0.25);
        }
        .btn-place-order {
            background: linear-gradient(135deg, #28a745, #20c997);
            border: none;
            padding: 12px 30px;
            font-size: 1.1rem;
            font-weight: 600;
            border-radius: 8px;
        }
        .btn-place-order:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(40, 167, 69, 0.4);
        }
    </style>
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg navbar-dark">
        <div class="container">
            <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/">
                <i class="fas fa-shopping-bag"></i> ShopEasy
            </a>
            <div class="navbar-nav ms-auto">
                <a class="nav-link" href="${pageContext.request.contextPath}/products">
                    <i class="fas fa-store"></i> Products
                </a>
                <a class="nav-link" href="${pageContext.request.contextPath}/cart">
                    <i class="fas fa-shopping-cart"></i> Cart
                </a>
            </div>
        </div>
    </nav>

    <div class="container mt-4">
        <div class="row">
            <div class="col-12">
                <h2 class="mb-4">
                    <i class="fas fa-credit-card"></i> Checkout
                </h2>
            </div>
        </div>

        <div class="row">
            <div class="col-lg-8">
                <div class="checkout-container">
                    <h4 class="mb-4">
                        <i class="fas fa-user"></i> Customer Information
                    </h4>

                    <!-- Error Messages -->
                    <c:if test="${not empty error}">
                        <div class="alert alert-danger">
                            <i class="fas fa-exclamation-circle"></i> ${error}
                        </div>
                    </c:if>

                    <!-- Success Messages -->
                    <c:if test="${not empty success}">
                        <div class="alert alert-success">
                            <i class="fas fa-check-circle"></i> ${success}
                        </div>
                    </c:if>

                    <!-- ✅ PROPER FORM SUBMISSION TO CHECKOUTSERVLET -->
                    <form method="post" action="${pageContext.request.contextPath}/user/checkout" id="checkoutForm">
                        <div class="row mb-3">
                            <div class="col-md-6">
                                <label for="email" class="form-label">Email Address *</label>
                                <input type="email" class="form-control" id="email" name="email" 
                                       value="${user.email}" required>
                            </div>
                            <div class="col-md-6">
                                <label for="phone" class="form-label">Phone Number *</label>
                                <input type="tel" class="form-control" id="phone" name="phone" 
                                       value="${user.phone}" required>
                            </div>
                        </div>

                        <h5 class="mb-3">
                            <i class="fas fa-shipping-fast"></i> Shipping Address
                        </h5>

                        <div class="mb-3">
                            <label for="shippingAddress" class="form-label">Full Address *</label>
                            <textarea class="form-control" id="shippingAddress" name="shippingAddress" 
                                      rows="3" placeholder="Enter your complete address..." required></textarea>
                        </div>

                        <h5 class="mb-3">
                            <i class="fas fa-file-invoice-dollar"></i> Billing Address
                        </h5>

                        <div class="form-check mb-3">
                            <input class="form-check-input" type="checkbox" id="sameAsShipping" checked>
                            <label class="form-check-label" for="sameAsShipping">
                                Same as shipping address
                            </label>
                        </div>

                        <div class="mb-3">
                            <textarea class="form-control" id="billingAddress" name="billingAddress" 
                                      rows="3" placeholder="Enter billing address..." required></textarea>
                        </div>

                        <h5 class="mb-3">
                            <i class="fas fa-credit-card"></i> Payment Method
                        </h5>

                        <div class="mb-3">
                            <div class="form-check">
                                <input class="form-check-input" type="radio" name="paymentMethod" 
                                       id="cod" value="Cash on Delivery" checked>
                                <label class="form-check-label" for="cod">
                                    <i class="fas fa-money-bill-wave"></i> Cash on Delivery
                                </label>
                            </div>
                            <div class="form-check">
                                <input class="form-check-input" type="radio" name="paymentMethod" 
                                       id="online" value="Online Payment">
                                <label class="form-check-label" for="online">
                                    <i class="fas fa-credit-card"></i> Online Payment
                                </label>
                            </div>
                        </div>

                        <div class="d-flex gap-3">
                            <a href="${pageContext.request.contextPath}/cart" class="btn btn-outline-secondary">
                                <i class="fas fa-arrow-left"></i> Back to Cart
                            </a>
                            <!-- ✅ PROPER SUBMIT BUTTON -->
                            <button type="submit" class="btn btn-place-order btn-success">
                                <i class="fas fa-check"></i> Place Order
                            </button>
                        </div>
                    </form>
                </div>
            </div>

            <div class="col-lg-4">
                <!-- Order Summary -->
                <div class="order-summary">
                    <h5 class="mb-3">
                        <i class="fas fa-receipt"></i> Order Summary
                    </h5>

                    <c:choose>
                        <c:when test="${not empty cart and not empty cart.items}">
                            <c:forEach items="${cart.items}" var="item">
                                <div class="d-flex justify-content-between mb-2">
                                    <div>
                                        <small><c:out value="${item.productName}"/> x ${item.quantity}</small>
                                    </div>
                                    <div>
                                        <small>₹<fmt:formatNumber value="${item.totalPrice}" pattern="##,##0.00"/></small>
                                    </div>
                                </div>
                            </c:forEach>

                            <hr>
                            <div class="d-flex justify-content-between mb-2">
                                <span>Subtotal (${cart.totalItems} items):</span>
                                <span>₹<fmt:formatNumber value="${cart.totalPrice}" pattern="##,##0.00"/></span>
                            </div>
                            <div class="d-flex justify-content-between mb-2">
                                <span>Shipping:</span>
                                <span class="text-success">FREE</span>
                            </div>
                            <hr>
                            <div class="d-flex justify-content-between">
                                <strong>Total:</strong>
                                <strong class="text-success">₹<fmt:formatNumber value="${cart.totalPrice}" pattern="##,##0.00"/></strong>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="alert alert-warning">
                                <i class="fas fa-exclamation-triangle"></i> 
                                Your cart is empty. <a href="${pageContext.request.contextPath}/products">Continue Shopping</a>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Same as shipping address functionality
        document.getElementById('sameAsShipping').addEventListener('change', function() {
            const billingAddress = document.getElementById('billingAddress');
            const shippingAddress = document.getElementById('shippingAddress');
            
            if (this.checked) {
                billingAddress.value = shippingAddress.value;
                billingAddress.readOnly = true;
            } else {
                billingAddress.readOnly = false;
            }
        });

        // Update billing when shipping changes
        document.getElementById('shippingAddress').addEventListener('input', function() {
            const sameAsShipping = document.getElementById('sameAsShipping');
            const billingAddress = document.getElementById('billingAddress');
            
            if (sameAsShipping.checked) {
                billingAddress.value = this.value;
            }
        });

        // Form validation
        document.getElementById('checkoutForm').addEventListener('submit', function(e) {
            const requiredFields = ['email', 'phone', 'shippingAddress', 'billingAddress'];
            let isValid = true;
            
            requiredFields.forEach(function(fieldId) {
                const field = document.getElementById(fieldId);
                if (!field.value.trim()) {
                    field.classList.add('is-invalid');
                    isValid = false;
                } else {
                    field.classList.remove('is-invalid');
                }
            });
            
            if (!isValid) {
                e.preventDefault();
                alert('Please fill in all required fields.');
            }
        });
    </script>
</body>
</html>
