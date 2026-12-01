<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<c:set var="reqUri" value="${empty requestScope['jakarta.servlet.forward.request_uri'] ? pageContext.request.requestURI : requestScope['jakarta.servlet.forward.request_uri']}" />
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <meta name="ctx-path" content="${ctx}" />
    <meta name="description" content="Northline Supply Co. — considered goods for the desk, the trail, and the rooms in between." />
    <title>Northline Supply Co.</title>
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
    <link rel="preconnect" href="https://cdn.jsdelivr.net" crossorigin />
    <link href="https://fonts.googleapis.com/css2?family=Fraunces:opsz,wght@9..144,400;9..144,500;9..144,600&family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet" />
    <link rel="stylesheet" href="${ctx}/assets/css/store.css" />
    <script type="module" src="${ctx}/assets/js/vendor/model-viewer.min.js"></script>
</head>
<body>
<a class="skip-link" href="#main">Skip to content</a>

<div class="announcement">
    <div class="wrap announcement__inner">
        <span>Free shipping over $75</span>
        <span class="announcement__note">Made to be used, repaired, and kept.</span>
    </div>
</div>

<header class="site-header">
    <div class="wrap site-header__inner">
        <a class="wordmark" href="${ctx}/" aria-label="Northline Supply Co. home">
            <span class="wordmark__name">Northline</span>
            <span class="wordmark__sub">Supply Co.</span>
        </a>

        <nav class="site-nav" aria-label="Primary">
            <a href="${ctx}/"
               class="nav-link ${reqUri == ctx || reqUri == ctx.concat('/') || reqUri.endsWith('/index.jsp') ? 'is-active' : ''}">
                Home
            </a>
            <a href="${ctx}/catalog/products"
               class="nav-link ${reqUri.contains('/catalog') ? 'is-active' : ''}">
                Collection
            </a>
            <a href="${ctx}/checkout"
               class="nav-link ${reqUri.contains('/checkout') ? 'is-active' : ''}">
                Checkout
            </a>
        </nav>

        <a href="${ctx}/cart"
           class="cart-link ${reqUri.contains('/cart') ? 'is-active' : ''}"
           aria-label="Cart, ${empty cartService.items ? 0 : cartService.items.size()} items">
            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6" aria-hidden="true">
                <path d="M6 2 3 6v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V6l-3-4Z" />
                <path d="M3 6h18" />
                <path d="M16 10a4 4 0 0 1-8 0" />
            </svg>
            <span>Bag</span>
            <span class="cart-count" id="cart-count"
                  data-cart-count>${empty cartService.items ? 0 : cartService.items.size()}</span>
        </a>
    </div>
</header>

<main id="main" class="wrap page">
