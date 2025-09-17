<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Order Confirmation - ShopEasy</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f8f9fa;
        }
        .navbar {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }
        .confirmation-card {
            background: white;
            border-radius: 15px;
            padding: 40px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            text-align: center;
        }
        .success-icon {
            color: #28a745;
            font-size: 4rem;
            margin-bottom: 20px;
        }
        .order-number {
            background: linear-gradient(135deg, #28a745, #20c997);
            color: white;
            padding: 10px 20px;
            border-radius: 25px;
            font-weight: bold;
            display: inline-block;
            margin: 20px 0;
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

    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-lg-8">
                <div class="confirmation-card">
                    <div class="success-icon">
                        <i class="fas fa-check-circle"></i>
                    </div>
                    
                    <h2 class="text-success mb-3">Order Placed Successfully!</h2>
                    <p class="lead text-muted">Thank you for your purchase. Your order has been confirmed.</p>
                    
                    <c:choose>
                        <c:when test="${not empty order}">
                            <div class="order-number">
                                Order #: <c:out value="${order.orderNumber}"/>
                            </div>
                            
                            <div class="row mt-4">
                                <div class="col-md-6">
                                    <div class="card">
                                        <div class="card-header">
                                            <h5><i class="fas fa-info-circle"></i> Order Details</h5>
                                        </div>
                                        <div class="card-body text-start">
                                            <p><strong>Order Date:</strong> 
                                                <c:choose>
                                                    <c:when test="${not empty order.createdAt}">
                                                        <fmt:formatDate value="${order.createdAt}" pattern="dd MMM yyyy, HH:mm"/>
                                                    </c:when>
                                                    <c:otherwise>
                                                        Just now
                                                    </c:otherwise>
                                                </c:choose>
                                            </p>
                                            <p><strong>Payment Method:</strong> <c:out value="${order.paymentMethod}"/></p>
                                            <p><strong>Total Amount:</strong> 
                                                <span class="text-success fw-bold">₹<fmt:formatNumber value="${order.totalAmount}" pattern="##,##0.00"/></span>
                                            </p>
                                        </div>
                                    </div>
                                </div>
                                
                                <div class="col-md-6">
                                    <div class="card">
                                        <div class="card-header">
                                            <h5><i class="fas fa-shipping-fast"></i> Delivery Address</h5>
                                        </div>
                                        <div class="card-body text-start">
                                            <p><c:out value="${order.shippingAddress}"/></p>
                                            <p><strong>Phone:</strong> <c:out value="${order.phone}"/></p>
                                            <p><strong>Email:</strong> <c:out value="${order.email}"/></p>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            
                            <c:if test="${not empty order.orderItems}">
                                <div class="card mt-4">
                                    <div class="card-header">
                                        <h5><i class="fas fa-list"></i> Order Items</h5>
                                    </div>
                                    <div class="card-body">
                                        <div class="table-responsive">
                                            <table class="table">
                                                <thead>
                                                    <tr>
                                                        <th>Product</th>
                                                        <th>Quantity</th>
                                                        <th>Price</th>
                                                        <th>Total</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <c:forEach items="${order.orderItems}" var="item">
                                                        <tr>
                                                            <td><c:out value="${item.productName}"/></td>
                                                            <td>${item.quantity}</td>
                                                            <td>₹<fmt:formatNumber value="${item.price}" pattern="##,##0.00"/></td>
                                                            <td>₹<fmt:formatNumber value="${item.totalPrice}" pattern="##,##0.00"/></td>
                                                        </tr>
                                                    </c:forEach>
                                                </tbody>
                                            </table>
                                        </div>
                                    </div>
                                </div>
                            </c:if>
                        </c:when>
                        <c:otherwise>
                            <div class="alert alert-warning">
                                <h4><i class="fas fa-exclamation-triangle"></i> Order Not Found</h4>
                                <p>We couldn't retrieve your order details. Please contact customer support if you need assistance.</p>
                            </div>
                        </c:otherwise>
                    </c:choose>
                    
                    <div class="mt-4">
                        <div class="alert alert-info">
                            <i class="fas fa-info-circle"></i>
                            <strong>What's Next?</strong><br>
                            • You will receive an email confirmation shortly<br>
                            • Your order will be processed within 1-2 business days<br>
                            • You can track your order status in your account
                        </div>
                    </div>
                    
                    <div class="mt-4">
                        <a href="${pageContext.request.contextPath}/products" class="btn btn-primary btn-lg me-3">
                            <i class="fas fa-shopping-bag"></i> Continue Shopping
                        </a>
                        <button class="btn btn-outline-success btn-lg" onclick="window.print()">
                            <i class="fas fa-print"></i> Print Order
                        </button>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
