<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Shopping Cart - ShopEasy</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f8f9fa;
        }
        .navbar {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }
        .cart-item {
            background: white;
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 15px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .cart-summary {
            background: white;
            border-radius: 10px;
            padding: 25px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            position: sticky;
            top: 20px;
        }
        .btn-quantity {
            width: 35px;
            height: 35px;
            border-radius: 50%;
            border: 1px solid #ddd;
            background: white;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .quantity-input {
            width: 60px;
            text-align: center;
            border: 1px solid #ddd;
            border-radius: 5px;
            height: 35px;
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
                <a class="nav-link" href="${pageContext.request.contextPath}/user/logout">
                    <i class="fas fa-sign-out-alt"></i> Logout
                </a>
            </div>
        </div>
    </nav>

    <div class="container mt-4">
        <div class="row">
            <div class="col-12">
                <h2 class="mb-4">
                    <i class="fas fa-shopping-cart"></i> Shopping Cart
                    <c:if test="${not empty cart and not empty cart.items}">
                        <span class="badge bg-primary ms-2">${cart.totalItems} items</span>
                    </c:if>
                </h2>
            </div>
        </div>

        <c:choose>
            <c:when test="${empty cart or empty cart.items}">
                <div class="row justify-content-center">
                    <div class="col-md-6">
                        <div class="text-center py-5">
                            <i class="fas fa-shopping-cart fa-5x text-muted mb-3"></i>
                            <h4>Your Cart is Empty</h4>
                            <p class="text-muted mb-4">Looks like you haven't added anything to your cart yet.</p>
                            <a href="${pageContext.request.contextPath}/products" class="btn btn-primary btn-lg">
                                <i class="fas fa-shopping-bag"></i> Start Shopping
                            </a>
                        </div>
                    </div>
                </div>
            </c:when>
            <c:otherwise>
                <div class="row">
                    <div class="col-lg-8">
                        <!-- Cart Items -->
                        <c:forEach items="${cart.items}" var="item">
                            <div class="cart-item">
                                <div class="row align-items-center">
                                    <div class="col-md-2">
                                        <c:choose>
                                            <c:when test="${not empty item.imageUrl}">
                                                <img src="${pageContext.request.contextPath}${item.imageUrl}" 
                                                     alt="${item.productName}" 
                                                     class="img-fluid rounded" style="max-height: 80px;">
                                            </c:when>
                                            <c:otherwise>
                                                <div class="bg-light rounded d-flex align-items-center justify-content-center" style="height: 80px; width: 80px;">
                                                    <i class="fas fa-image text-muted"></i>
                                                </div>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                    <div class="col-md-4">
                                        <h6 class="mb-1"><c:out value="${item.productName}"/></h6>
                                        <p class="text-muted mb-0">₹<fmt:formatNumber value="${item.price}" pattern="##,##0.00"/> each</p>
                                    </div>
                                    <div class="col-md-3">
                                        <div class="d-flex align-items-center">
                                            <form method="post" action="${pageContext.request.contextPath}/cart" class="d-inline">
                                                <input type="hidden" name="action" value="update">
                                                <input type="hidden" name="productId" value="${item.productId}">
                                                <button type="submit" name="quantity" value="${item.quantity - 1}" 
                                                        class="btn btn-quantity" ${item.quantity <= 1 ? 'disabled' : ''}>
                                                    <i class="fas fa-minus"></i>
                                                </button>
                                            </form>
                                            <input type="text" value="${item.quantity}" class="quantity-input mx-2" readonly>
                                            <form method="post" action="${pageContext.request.contextPath}/cart" class="d-inline">
                                                <input type="hidden" name="action" value="update">
                                                <input type="hidden" name="productId" value="${item.productId}">
                                                <button type="submit" name="quantity" value="${item.quantity + 1}" class="btn btn-quantity">
                                                    <i class="fas fa-plus"></i>
                                                </button>
                                            </form>
                                        </div>
                                    </div>
                                    <div class="col-md-2">
                                        <h6 class="text-success mb-1">₹<fmt:formatNumber value="${item.totalPrice}" pattern="##,##0.00"/></h6>
                                    </div>
                                    <div class="col-md-1">
                                        <form method="post" action="${pageContext.request.contextPath}/cart" class="d-inline">
                                            <input type="hidden" name="action" value="remove">
                                            <input type="hidden" name="productId" value="${item.productId}">
                                            <button type="submit" class="btn btn-outline-danger btn-sm">
                                                <i class="fas fa-trash"></i>
                                            </button>
                                        </form>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                    
                    <div class="col-lg-4">
                        <!-- Cart Summary -->
                        <div class="cart-summary">
                            <h5 class="mb-3">Order Summary</h5>
                            <div class="d-flex justify-content-between mb-2">
                                <span>Items (${cart.totalItems}):</span>
                                <span>₹<fmt:formatNumber value="${cart.totalPrice}" pattern="##,##0.00"/></span>
                            </div>
                            <div class="d-flex justify-content-between mb-2">
                                <span>Shipping:</span>
                                <span class="text-success">FREE</span>
                            </div>
                            <hr>
                            <div class="d-flex justify-content-between mb-3">
                                <strong>Total:</strong>
                                <strong class="text-success">₹<fmt:formatNumber value="${cart.totalPrice}" pattern="##,##0.00"/></strong>
                            </div>
                            
                            <!-- ✅ UPDATED: This is the fixed "Proceed to Checkout" button -->
                            <a href="${pageContext.request.contextPath}/user/checkout" class="btn btn-success btn-lg w-100 mb-2">
                                <i class="fas fa-credit-card"></i> Proceed to Checkout
                            </a>
                            
                            <a href="${pageContext.request.contextPath}/products" class="btn btn-outline-primary w-100 mb-2">
                                <i class="fas fa-shopping-bag"></i> Continue Shopping
                            </a>
                            
                            <form method="post" action="${pageContext.request.contextPath}/cart" class="d-inline w-100">
                                <input type="hidden" name="action" value="clear">
                                <button type="submit" class="btn btn-outline-danger w-100" onclick="return confirm('Clear all items from cart?')">
                                    <i class="fas fa-trash"></i> Clear Cart
                                </button>
                            </form>
                        </div>
                    </div>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
