<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<jsp:include page="header.jsp" />

<nav class="breadcrumb" aria-label="Breadcrumb">
    <a href="${ctx}/catalog/products">Collection</a>
    <span aria-hidden="true">/</span>
    <c:choose>
        <c:when test="${not empty product}">
            <a href="${ctx}/catalog/products?category=${product.category}">${product.category}</a>
            <span aria-hidden="true">/</span>
            <span><c:out value="${product.name}" /></span>
        </c:when>
        <c:otherwise>
            <span>Object not found</span>
        </c:otherwise>
    </c:choose>
</nav>

<c:choose>
    <c:when test="${not empty product}">
        <div class="detail">
            <div class="detail-media">
                <div class="detail-stage">
                    <span class="detail-stage__sku">SKU-00${product.id}</span>

                    <c:choose>
                        <c:when test="${not empty product.modelUrl}">
                            <model-viewer id="detail-model"
                                    src="${product.modelUrl}"
                                    alt="Interactive 3D model of ${product.name}"
                                    camera-controls
                                    auto-rotate
                                    rotation-per-second="14deg"
                                    shadow-intensity="1"
                                    shadow-softness="0.95"
                                    exposure="1.05"
                                    environment-image="neutral"
                                    interaction-prompt="none"
                                    camera-orbit="32deg 72deg 108%"
                                    min-field-of-view="14deg"
                                    max-field-of-view="50deg"
                                    touch-action="pan-y">
                                <div class="model-skeleton" slot="poster" aria-hidden="true"></div>
                                <div class="model-progress" slot="progress-bar">
                                    <div class="model-progress__bar" data-progress-bar></div>
                                </div>
                            </model-viewer>
                            <div class="model-fallback">
                                The 3D preview could not load. Specs and purchase options are
                                still available.
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="model-fallback" style="display:grid;">
                                A 3D preview is being prepared for this object.
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>

                <div class="media-toolbar">
                    <div class="camera-presets" role="group" aria-label="Camera angle presets">
                        <button type="button" class="chip-btn" data-camera-preset="32deg 72deg 108%">3/4</button>
                        <button type="button" class="chip-btn" data-camera-preset="0deg 85deg 105%">Front</button>
                        <button type="button" class="chip-btn" data-camera-preset="0deg 12deg 105%">Top</button>
                        <button type="button" class="chip-btn" data-camera-preset="70deg 68deg 95%">Detail</button>
                        <button type="button" class="chip-btn" data-camera-reset>Reset view</button>
                    </div>
                    <button type="button" class="btn btn--ghost btn--sm" data-rotate-toggle aria-pressed="false">
                        Pause rotation
                    </button>
                </div>
                <p class="media-hint">Drag to orbit &middot; scroll to zoom &middot; double-click to reset the camera</p>
            </div>

            <div class="detail-info">
                <span class="detail-category">${product.category}</span>
                <h1 class="detail-title"><c:out value="${product.name}" /></h1>

                <div class="detail-price-row">
                    <span class="price price--lg">
                        <fmt:formatNumber value="${product.price}" type="currency"
                                          currencySymbol="$" minFractionDigits="2" maxFractionDigits="2" />
                    </span>
                    <span class="detail-tax-note">Taxes and duties included</span>
                </div>

                <p class="detail-desc"><c:out value="${product.description}" /></p>

                <div class="detail-badges">
                    <span class="badge badge--stock">In stock &middot; ships in 48 h</span>
                    <span class="badge">Free delivery over $75</span>
                    <span class="badge">30-day returns</span>
                </div>

                <div class="detail-actions">
                    <form action="${ctx}/cart/add" method="post" data-async-cart="true"
                          data-product-name="${product.name}">
                        <input type="hidden" name="productId" value="${product.id}" />
                        <button type="submit" class="btn btn--primary">Add to cart</button>
                    </form>
                    <form action="${ctx}/cart/add" method="post">
                        <input type="hidden" name="productId" value="${product.id}" />
                        <button type="submit" class="btn btn--ghost">Buy now &middot; go to cart</button>
                    </form>
                </div>

                <div class="spec-tabs" role="tablist" aria-label="Product information">
                    <button type="button" class="spec-tab is-active" data-tab-target="tab-overview"
                            role="tab" aria-selected="true">Overview</button>
                    <button type="button" class="spec-tab" data-tab-target="tab-specs"
                            role="tab" aria-selected="false">Specifications</button>
                    <button type="button" class="spec-tab" data-tab-target="tab-shipping"
                            role="tab" aria-selected="false">Shipping &amp; returns</button>
                </div>

                <div id="tab-overview" class="spec-panel is-active" role="tabpanel">
                    <p>
                        Bought directly from the maker and inspected on our bench before it is
                        listed. Small marks or variations in the finish are part of the material,
                        not a defect.
                    </p>
                    <p style="margin-top: 10px;">
                        Each order includes a printed care sheet, a parts list with supplier names,
                        and access to our repair service for two years.
                    </p>
                </div>

                <div id="tab-specs" class="spec-panel" role="tabpanel">
                    <dl class="spec-list">
                        <div>
                            <dt>Object ID</dt>
                            <dd>SKU-00${product.id}</dd>
                        </div>
                        <div>
                            <dt>Category</dt>
                            <dd>${product.category}</dd>
                        </div>
                        <div>
                            <dt>Finish</dt>
                            <dd>Natural / anodised</dd>
                        </div>
                        <div>
                            <dt>Warranty</dt>
                            <dd>2 years, parts and labour</dd>
                        </div>
                        <div>
                            <dt>Packaging</dt>
                            <dd>Recycled board, plastic-free</dd>
                        </div>
                    </dl>
                </div>

                <div id="tab-shipping" class="spec-panel" role="tabpanel">
                    <p>
                        Dispatched from Portland within 48 hours, Monday to Friday. Delivery is
                        carbon-balanced and tracked; orders over $75 ship free within the
                        continental United States.
                    </p>
                    <p style="margin-top: 10px;">
                        Returns are accepted within 30 days in original condition. Write to the
                        bench and we will send a prepaid label &mdash; no forms, no restocking fee.
                    </p>
                </div>

                <section class="detail-reviews" style="margin-top: 28px; padding-top: 20px; border-top: 1px solid var(--border, #e5e5e0);">
                    <h2 style="font-size: 1.05rem; margin-bottom: 12px;">Customer Reviews</h2>
                    <c:choose>
                        <c:when test="${not empty product.reviews}">
                            <ul style="list-style: none; padding: 0; margin: 0; display: grid; gap: 12px;">
                                <c:forEach var="review" items="${product.reviews}">
                                    <li style="padding: 12px; border: 1px solid var(--border, #e5e5e0); border-radius: 8px;">
                                        <div style="font-weight: 600; margin-bottom: 4px;">
                                            Rating: ${review.rating} / 5
                                        </div>
                                        <p style="margin: 0;"><c:out value="${review.comment}" /></p>
                                    </li>
                                </c:forEach>
                            </ul>
                        </c:when>
                        <c:otherwise>
                            <p style="color: var(--muted, #6b6b66); margin: 0;">No reviews yet for this product.</p>
                        </c:otherwise>
                    </c:choose>
                </section>
            </div>
        </div>
    </c:when>
    <c:otherwise>
        <div class="empty-state" style="margin-top: 32px;">
            <span class="eyebrow" style="justify-content:center;">Error 404</span>
            <h2>That object is not on the shelf</h2>
            <p>The SKU may have sold out or the link may be older than the collection.</p>
            <a href="${ctx}/catalog/products" class="btn btn--primary">Back to the collection</a>
        </div>
    </c:otherwise>
</c:choose>

<jsp:include page="footer.jsp" />
