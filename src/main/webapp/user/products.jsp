<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Products - ShopEasy</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f8f9fa;
        }
        .navbar {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }
        .product-card {
            transition: transform 0.3s ease;
            border: none;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .product-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 5px 20px rgba(0,0,0,0.15);
        }
        .price {
            color: #28a745;
            font-weight: bold;
            font-size: 1.2rem;
        }
        .btn-cart {
            background: linear-gradient(45deg, #28a745, #20c997);
            border: none;
            transition: all 0.3s ease;
        }
        .btn-cart:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(40, 167, 69, 0.4);
        }
        .image-container {
            position: relative;
            overflow: hidden;
            border-radius: 8px;
        }
        .product-image {
            transition: transform 0.3s ease;
            border-radius: 8px;
        }
        .product-image:hover {
            transform: scale(1.05);
        }
        .image-loading {
            background: linear-gradient(90deg, #f0f0f0 25%, #e0e0e0 50%, #f0f0f0 75%);
            background-size: 200% 100%;
            animation: loading 1.5s infinite;
        }
        @keyframes loading {
            0% { background-position: 200% 0; }
            100% { background-position: -200% 0; }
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
                <a class="nav-link" href="${pageContext.request.contextPath}/cart">
                    <i class="fas fa-shopping-cart"></i> Cart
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
                    <i class="fas fa-store"></i> Our Products
                    <span class="badge bg-primary ms-2">${fn:length(products)} items</span>
                </h2>
            </div>
        </div>
        
        <c:choose>
            <c:when test="${empty products}">
                <div class="row justify-content-center">
                    <div class="col-md-8">
                        <div class="alert alert-info text-center py-5">
                            <i class="fas fa-box-open fa-3x mb-3 text-muted"></i>
                            <h4>No Products Available</h4>
                            <p class="mb-0">Please add some products from the admin panel or check back later.</p>
                        </div>
                    </div>
                </div>
            </c:when>
            <c:otherwise>
                <div class="row">
                    <c:forEach items="${products}" var="product">
                        <div class="col-lg-4 col-md-6 mb-4">
                            <div class="card product-card h-100">
                                <div class="card-img-top bg-light d-flex align-items-center justify-content-center image-container" style="height: 200px;">
                                    <c:choose>
                                        <c:when test="${not empty product.imageUrl}">
                                            <img src="${pageContext.request.contextPath}${product.imageUrl}" 
                                                 alt="<c:out value='${product.name}'/>" 
                                                 class="img-fluid product-image" 
                                                 style="max-height: 180px; max-width: 100%; object-fit: cover;"
                                                 onerror="this.onerror=null; this.src='${pageContext.request.contextPath}/images/no-image.png'; this.style.display='none'; this.nextElementSibling.style.display='flex';">
                                        </c:when>
                                        <c:otherwise>
                                            <div class="d-flex align-items-center justify-content-center h-100">
                                                <i class="fas fa-image fa-3x text-muted"></i>
                                            </div>
                                        </c:otherwise>
                                    </c:choose>
                                    <!-- Fallback for broken images -->
                                    <div class="d-flex align-items-center justify-content-center h-100" style="display: none;">
                                        <i class="fas fa-image fa-3x text-muted"></i>
                                    </div>
                                </div>
                                <div class="card-body d-flex flex-column">
                                    <h5 class="card-title">
                                        <c:out value="${product.name}"/>
                                    </h5>
                                    <p class="card-text flex-grow-1">
                                        <c:out value="${product.description}"/>
                                    </p>
                                    <div class="mt-auto">
                                        <div class="d-flex justify-content-between align-items-center mb-3">
                                            <span class="price">
                                                ₹<fmt:formatNumber value="${product.price}" pattern="##,##0.00"/>
                                            </span>
                                            <small class="text-muted">
                                                <c:choose>
                                                    <c:when test="${product.stockQuantity > 0}">
                                                        <i class="fas fa-check-circle text-success"></i>
                                                        ${product.stockQuantity} in stock
                                                    </c:when>
                                                    <c:otherwise>
                                                        <i class="fas fa-times-circle text-danger"></i>
                                                        Out of stock
                                                    </c:otherwise>
                                                </c:choose>
                                            </small>
                                        </div>
                                        <c:choose>
                                            <c:when test="${product.stockQuantity > 0}">
                                                <button class="btn btn-cart btn-success w-100" 
                                                        onclick="addToCart(${product.id})">
                                                    <i class="fas fa-cart-plus"></i> Add to Cart
                                                </button>
                                            </c:when>
                                            <c:otherwise>
                                                <button class="btn btn-secondary w-100" disabled>
                                                    <i class="fas fa-ban"></i> Out of Stock
                                                </button>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
    function addToCart(productId) {
        // Create a form to submit the add to cart request
        const form = document.createElement('form');
        form.method = 'POST';
        form.action = '${pageContext.request.contextPath}/cart';
        
        // Add hidden fields
        const actionField = document.createElement('input');
        actionField.type = 'hidden';
        actionField.name = 'action';
        actionField.value = 'add';
        form.appendChild(actionField);
        
        const productIdField = document.createElement('input');
        productIdField.type = 'hidden';
        productIdField.name = 'productId';
        productIdField.value = productId;
        form.appendChild(productIdField);
        
        const quantityField = document.createElement('input');
        quantityField.type = 'hidden';
        quantityField.name = 'quantity';
        quantityField.value = '1';
        form.appendChild(quantityField);
        
        // Submit the form
        document.body.appendChild(form);
        form.submit();
    }
</script>

</body>
</html>
