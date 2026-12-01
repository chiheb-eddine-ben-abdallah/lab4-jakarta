<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<jsp:include page="header.jsp" />

<section class="page-head">
    <div>
        <span class="eyebrow">Bag &middot; ${empty cart ? 0 : cart.size()} items</span>
        <h1 class="page-title">Your bag</h1>
    </div>
    <p class="page-lede">
        Reserved for 60 minutes while you decide. Prices include duties and carbon-balanced
        delivery.
    </p>
</section>

<c:choose>
    <c:when test="${empty cart}">
        <div class="empty-state" style="margin-top: 40px;">
            <h2>Your bag is empty</h2>
            <p>Start with the Field 35mm, or browse the six objects currently on the shelf.</p>
            <a href="${ctx}/catalog/products" class="btn btn--primary">Shop the collection</a>
        </div>
    </c:when>
    <c:otherwise>
        <c:set var="cartTotal" value="0" />
        <c:forEach var="item" items="${cart}">
            <c:set var="cartTotal" value="${cartTotal + item.price}" />
        </c:forEach>

        <div class="cart-layout">
            <div>
                <table class="cart-table">
                    <thead>
                    <tr>
                        <th scope="col">Object</th>
                        <th scope="col">Qty</th>
                        <th scope="col">Price</th>
                        <th scope="col"><span class="visually-hidden">Remove</span></th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="item" items="${cart}">
                        <tr>
                            <td>
                                <div class="cart-product">
                                    <div class="cart-thumb" aria-hidden="true">
                                        <c:if test="${not empty item.modelUrl}">
                                            <model-viewer
                                                    src="${item.modelUrl}"
                                                    alt=""
                                                    auto-rotate
                                                    rotation-per-second="24deg"
                                                    shadow-intensity="0.6"
                                                    exposure="1"
                                                    environment-image="neutral"
                                                    interaction-prompt="none"
                                                    loading="lazy"
                                                    reveal="auto"
                                                    camera-orbit="32deg 72deg 115%">
                                                <div class="model-skeleton" slot="poster"></div>
                                            </model-viewer>
                                        </c:if>
                                    </div>
                                    <div>
                                        <div class="cart-product__name">
                                            <a href="${ctx}/catalog/product?id=${item.id}">
                                                <c:out value="${item.name}" />
                                            </a>
                                        </div>
                                        <div class="cart-product__meta">
                                            SKU-00${item.id} &middot; ${item.category}
                                        </div>
                                    </div>
                                </div>
                            </td>
                            <td data-label="Qty"><span class="cart-qty">1</span></td>
                            <td data-label="Price">
                                <span class="price">
                                    <fmt:formatNumber value="${item.price}" type="currency"
                                                      currencySymbol="$" minFractionDigits="2" maxFractionDigits="2" />
                                </span>
                            </td>
                            <td data-label="Remove">
                                <form action="${ctx}/cart/remove" method="post">
                                    <input type="hidden" name="productId" value="${item.id}" />
                                    <button type="submit" class="cart-remove">Remove</button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>

                <div style="margin-top: 20px;">
                    <a href="${ctx}/catalog/products" class="btn btn--text">&larr; Continue shopping</a>
                </div>
            </div>

            <aside class="summary" aria-label="Order summary">
                <h2 class="summary__title">Order summary</h2>
                <div class="summary__rows">
                    <div class="summary-row">
                        <span>Subtotal &middot; ${cart.size()} items</span>
                        <span>
                            <fmt:formatNumber value="${cartTotal}" type="currency"
                                              currencySymbol="$" minFractionDigits="2" maxFractionDigits="2" />
                        </span>
                    </div>
                    <div class="summary-row">
                        <span>Shipping</span>
                        <span>Free</span>
                    </div>
                    <div class="summary-row">
                        <span>Duties &amp; tax</span>
                        <span>Included</span>
                    </div>
                </div>
                <div class="summary-total">
                    <span>Total</span>
                    <span class="price">
                        <fmt:formatNumber value="${cartTotal}" type="currency"
                                          currencySymbol="$" minFractionDigits="2" maxFractionDigits="2" />
                    </span>
                </div>
                <div class="summary__actions">
                    <a href="${ctx}/checkout" class="btn btn--primary btn--block">
                        Checkout &middot; place order
                    </a>
                    <a href="${ctx}/catalog/products" class="btn btn--ghost btn--block">
                        Keep browsing
                    </a>
                </div>
                <p class="summary__note">
                    Secure session checkout. Your bag is held by the application server until
                    the order is confirmed.
                </p>
            </aside>
        </div>
    </c:otherwise>
</c:choose>

<jsp:include page="footer.jsp" />
