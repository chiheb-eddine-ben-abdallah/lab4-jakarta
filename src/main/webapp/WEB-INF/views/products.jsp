<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<jsp:include page="header.jsp" />

<section class="page-head">
    <div>
        <span class="eyebrow">Collection &middot; ${products.size()} objects</span>
        <h1 class="page-title">The collection</h1>
    </div>
    <div>
        <p class="page-lede">
            Six pieces we use ourselves: a compact rangefinder, a two-way speaker, a daily
            trainer, two seats for the living room, and a bottle that survives the commute.
        </p>
        <p class="page-lede">
            Everything is in stock and ships within 48 hours. Prices include duties and
            carbon-balanced delivery.
        </p>
    </div>
</section>

<section class="catalog-toolbar" aria-label="Filter and sort products">
    <div class="filter-pills">
        <a href="${ctx}/catalog/products"
           class="filter-pill ${empty param.category ? 'is-active' : ''}">All</a>
        <a href="${ctx}/catalog/products?category=Electronics"
           class="filter-pill ${param.category eq 'Electronics' ? 'is-active' : ''}">Electronics</a>
        <a href="${ctx}/catalog/products?category=Footwear"
           class="filter-pill ${param.category eq 'Footwear' ? 'is-active' : ''}">Footwear</a>
        <a href="${ctx}/catalog/products?category=Home"
           class="filter-pill ${param.category eq 'Home' ? 'is-active' : ''}">Home</a>
    </div>

    <div class="toolbar-controls">
        <div class="search-box">
            <input type="search" id="catalog-search" placeholder="Search the collection"
                   aria-label="Search products" />
            <span class="search-box__kbd" aria-hidden="true">/</span>
        </div>
        <select id="catalog-sort" class="select" aria-label="Sort products">
            <option value="default">Sort: Featured</option>
            <option value="price-asc">Price: low to high</option>
            <option value="price-desc">Price: high to low</option>
            <option value="name-asc">Name: A to Z</option>
        </select>
        <span id="catalog-result-count" class="result-count">${products.size()} objects</span>
    </div>
</section>

<section id="catalog-grid" class="product-grid" aria-label="Products">
    <c:forEach var="product" items="${products}" varStatus="loop">
        <article class="product-card ${loop.first ? 'product-card--feature' : ''}"
                 data-id="${product.id}"
                 data-name="${product.name}"
                 data-category="${product.category}"
                 data-price="${product.price}">
            <div class="product-media">
                <span class="product-media__sku">SKU-00${product.id}</span>
                <span class="product-media__hint" aria-hidden="true">Drag to rotate</span>

                <c:choose>
                    <c:when test="${not empty product.modelUrl}">
                        <model-viewer
                                src="${product.modelUrl}"
                                alt="Interactive 3D model of ${product.name}"
                                camera-controls
                                disable-zoom
                                auto-rotate
                                rotation-per-second="18deg"
                                shadow-intensity="0.8"
                                shadow-softness="0.9"
                                exposure="1.05"
                                environment-image="neutral"
                                interaction-prompt="none"
                                loading="lazy"
                                reveal="auto"
                                camera-orbit="32deg 72deg 108%"
                                min-field-of-view="16deg"
                                max-field-of-view="46deg">
                            <div class="model-skeleton" slot="poster" aria-hidden="true"></div>
                            <div class="model-progress" slot="progress-bar">
                                <div class="model-progress__bar" data-progress-bar></div>
                            </div>
                        </model-viewer>
                        <div class="model-fallback">
                            Preview unavailable. Open the product page for photos and specs.
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="model-fallback" style="display:grid;">
                            A 3D preview is being prepared for this object.
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>

            <div class="product-card__body">
                <div class="product-card__meta">
                    <span>${product.category}</span>
                    <span class="stock">In stock</span>
                </div>
                <h2 class="product-card__title">
                    <a href="${ctx}/catalog/product?id=${product.id}">
                        <c:out value="${product.name}" />
                    </a>
                </h2>
                <p class="product-card__desc">
                    <c:out value="${product.description}" />
                </p>
            </div>

            <div class="product-card__footer">
                <span class="price">
                    <fmt:formatNumber value="${product.price}" type="currency"
                                      currencySymbol="$" minFractionDigits="2" maxFractionDigits="2" />
                </span>
                <div class="product-card__actions">
                    <a href="${ctx}/catalog/product?id=${product.id}" class="btn btn--ghost btn--sm">
                        Details
                    </a>
                    <form action="${ctx}/cart/add" method="post" data-async-cart="true"
                          data-product-name="${product.name}">
                        <input type="hidden" name="productId" value="${product.id}" />
                        <button type="submit" class="btn btn--primary btn--sm">Add to cart</button>
                    </form>
                </div>
            </div>
        </article>
    </c:forEach>

    <aside class="grid-note">
        <span class="grid-note__label">From the bench</span>
        <div>
            <h3>Every object arrives with a parts sheet.</h3>
            <p>Fasteners, finishes, and replacement cords are listed by name, so a repair in
                year four is a phone call rather than a landfill.</p>
        </div>
        <a class="section-link" href="${ctx}/catalog/products">Read the repair policy</a>
    </aside>
</section>

<div id="catalog-empty-filter" class="empty-state" style="display: none; margin-top: 28px;">
    <h2>Nothing matches that search</h2>
    <p>Try a shorter phrase, or clear the filters to see all six objects.</p>
    <button type="button" class="btn btn--ghost" data-clear-filters>Clear filters</button>
</div>

<jsp:include page="footer.jsp" />
