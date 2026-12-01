</main>

<footer class="site-footer">
    <div class="wrap footer-grid">
        <div class="footer-brand">
            <span class="wordmark__name">Northline</span>
            <p>Considered goods for the desk, the trail, and the rooms in between.</p>
        </div>

        <div class="footer-col">
            <h2>Shop</h2>
            <a href="${pageContext.request.contextPath}/catalog/products">All products</a>
            <a href="${pageContext.request.contextPath}/catalog/products?category=Electronics">Electronics</a>
            <a href="${pageContext.request.contextPath}/catalog/products?category=Footwear">Footwear</a>
            <a href="${pageContext.request.contextPath}/catalog/products?category=Home">Home</a>
        </div>

        <div class="footer-col">
            <h2>Service</h2>
            <a href="${pageContext.request.contextPath}/cart">Your cart</a>
            <a href="${pageContext.request.contextPath}/checkout">Checkout</a>
            <a href="${pageContext.request.contextPath}/">Storefront</a>
        </div>

        <div class="footer-col">
            <h2>Built with</h2>
            <p class="footer-meta">Jakarta EE 11<br />Servlets · EJB · CDI</p>
        </div>
    </div>

    <div class="wrap footer-bottom">
        <span>&copy; 2026 Northline Supply Co.</span>
        <span>WildFly 42 · Lab 03 build</span>
    </div>
</footer>

<div id="toast-stack" class="toast-stack" aria-live="polite"></div>

<script src="${pageContext.request.contextPath}/assets/js/store.js" defer></script>
</body>
</html>
