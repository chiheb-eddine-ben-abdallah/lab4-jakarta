<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<jsp:include page="header.jsp" />

<section class="page-head">
    <div>
        <span class="eyebrow">Checkout &middot; secure session</span>
        <h1 class="page-title">Finish the order</h1>
    </div>
    <p class="page-lede">
        Two steps, three fields, no account. We only use your details to pack and deliver the
        order &mdash; nothing is stored after dispatch.
    </p>
</section>

<c:if test="${not empty error}">
    <div class="alert alert--error" role="alert">
        <span class="alert__icon" aria-hidden="true">!</span>
        <div>
            <strong>Order not placed.</strong> <c:out value="${error}" />
            <div class="alert__actions">
                <a href="${ctx}/catalog/products" class="btn btn--ghost btn--sm">Back to the collection</a>
            </div>
        </div>
    </div>
</c:if>

<c:if test="${not empty confirmationName}">
    <div class="alert alert--success" role="status">
        <span class="alert__icon" aria-hidden="true">&check;</span>
        <div>
            <strong>Order confirmed.</strong>
            Thank you, <c:out value="${confirmationName}" />. Your bag has been cleared and the
            order is on the bench for packing.
            <div class="alert__actions">
                <a href="${ctx}/catalog/products" class="btn btn--ghost btn--sm">Keep shopping</a>
            </div>
        </div>
    </div>
</c:if>

<div class="checkout-layout">
    <form action="${ctx}/checkout" method="post" class="checkout-form" data-checkout-form novalidate>
        <fieldset class="fieldset">
            <legend class="fieldset__legend">Contact</legend>
            <div class="field-grid">
                <div class="field">
                    <label for="checkout-name">Full name</label>
                    <input id="checkout-name" type="text" name="name" placeholder="Ada Lovelace"
                           autocomplete="name" required
                           data-error-message="Enter the name for the delivery." />
                    <span class="field__error" id="checkout-name-error" aria-live="polite"></span>
                </div>
                <div class="field">
                    <label for="checkout-email">Email</label>
                    <input id="checkout-email" type="email" name="email" placeholder="ada@example.com"
                           autocomplete="email" required
                           data-error-message="Enter a valid email for the receipt." />
                    <span class="field__error" id="checkout-email-error" aria-live="polite"></span>
                </div>
            </div>
        </fieldset>

        <fieldset class="fieldset">
            <legend class="fieldset__legend">Delivery</legend>
            <div class="field-grid">
                <div class="field field--full">
                    <label for="checkout-address">Street address</label>
                    <textarea id="checkout-address" name="address" rows="3"
                              placeholder="14 Alder Street, Apt 3, Portland, OR 97205"
                              autocomplete="street-address" required
                              data-error-message="Add a street address so we can ship the order."></textarea>
                    <span class="field__error" id="checkout-address-error" aria-live="polite"></span>
                </div>
            </div>
        </fieldset>

        <div class="checkout-actions">
            <span class="checkout-actions__note">
                By placing the order you agree to the 30-day return policy.
            </span>
            <button type="submit" class="btn btn--primary">Place order</button>
        </div>
    </form>

    <aside class="summary" aria-label="Order summary">
        <h2 class="summary__title">In your bag</h2>
        <c:choose>
            <c:when test="${empty cartService.items}">
                <p style="margin-top: 14px; font-size: 13px; color: var(--muted);">
                    Your bag is empty. <a class="section-link" href="${ctx}/catalog/products">Shop the collection</a>
                </p>
            </c:when>
            <c:otherwise>
                <div style="margin-top: 8px;">
                    <c:set var="checkoutTotal" value="0" />
                    <c:forEach var="item" items="${cartService.items}">
                        <c:set var="checkoutTotal" value="${checkoutTotal + item.price}" />
                        <div class="checkout-summary-item">
                            <span>
                                <c:out value="${item.name}" />
                                <span style="color: var(--muted);"> &middot; 1</span>
                            </span>
                            <span>
                                <fmt:formatNumber value="${item.price}" type="currency"
                                                  currencySymbol="$" minFractionDigits="2" maxFractionDigits="2" />
                            </span>
                        </div>
                    </c:forEach>
                </div>
                <div class="summary__rows">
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
                        <fmt:formatNumber value="${checkoutTotal}" type="currency"
                                          currencySymbol="$" minFractionDigits="2" maxFractionDigits="2" />
                    </span>
                </div>
                <div class="summary__actions">
                    <a href="${ctx}/cart" class="btn btn--ghost btn--block">Edit bag</a>
                </div>
            </c:otherwise>
        </c:choose>
        <p class="summary__note">
            Orders over $75 ship free. Everything is packed in recycled board and sent tracked.
        </p>
    </aside>
</div>

<jsp:include page="footer.jsp" />
