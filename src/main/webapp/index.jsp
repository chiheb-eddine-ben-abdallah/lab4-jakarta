<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<jsp:include page="/WEB-INF/views/header.jsp" />

<section class="hero">
    <div class="hero__copy">
        <span class="eyebrow">Est. 2019 &middot; Portland, Oregon</span>
        <h1 class="hero__title">Objects for a <em>slower</em> kind of work.</h1>
        <p class="hero__lede">
            A small collection of cameras, audio, footwear, and furniture chosen for how they
            age &mdash; not how they photograph. Every piece is in stock, repairable, and shipped
            from our own bench.
        </p>
        <div class="hero__actions">
            <a href="${pageContext.request.contextPath}/catalog/products" class="btn btn--primary">
                Shop the collection
            </a>
            <a href="${pageContext.request.contextPath}/catalog/product?id=1" class="btn btn--ghost">
                See the Field 35mm
            </a>
        </div>

        <dl class="hero__meta">
            <div class="hero__stat">
                <dt>06</dt>
                <dd>Objects in stock</dd>
            </div>
            <div class="hero__stat">
                <dt>48 h</dt>
                <dd>Dispatch window</dd>
            </div>
            <div class="hero__stat">
                <dt>02 yr</dt>
                <dd>Repair guarantee</dd>
            </div>
        </dl>
    </div>

    <div class="hero__media">
        <div class="hero__stage">
            <span class="hero__badge">Featured &middot; SKU-001</span>
            <model-viewer
                    src="https://cdn.jsdelivr.net/gh/KhronosGroup/glTF-Sample-Assets@main/Models/AntiqueCamera/glTF-Binary/AntiqueCamera.glb"
                    alt="Field 35mm Camera, interactive 3D model"
                    camera-controls
                    disable-zoom
                    auto-rotate
                    rotation-per-second="16deg"
                    shadow-intensity="0.85"
                    shadow-softness="0.9"
                    exposure="1.05"
                    environment-image="neutral"
                    interaction-prompt="none"
                    loading="lazy"
                    reveal="auto"
                    camera-orbit="30deg 74deg 105%"
                    min-field-of-view="18deg"
                    max-field-of-view="45deg">
                <div class="model-skeleton" slot="poster" aria-hidden="true"></div>
                <div class="model-progress" slot="progress-bar">
                    <div class="model-progress__bar" data-progress-bar></div>
                </div>
                <div class="model-fallback" slot="error">
                    The 3D preview could not load. Open the product page for full details.
                </div>
            </model-viewer>
            <div class="model-fallback">
                The camera preview is unavailable right now. The product page still has full details.
            </div>
        </div>
        <div class="hero__caption">
            <span><strong>Field 35mm Camera</strong> &mdash; $349.00</span>
            <a class="section-link" href="${pageContext.request.contextPath}/catalog/product?id=1">
                View details
            </a>
        </div>
    </div>
</section>

<section class="section">
    <div class="section-head">
        <h2 class="section-title">Browse by room</h2>
        <a class="section-link" href="${pageContext.request.contextPath}/catalog/products">
            All 06 objects
        </a>
    </div>

    <div class="tile-grid">
        <a class="tile" href="${pageContext.request.contextPath}/catalog/products?category=Electronics">
            <span class="tile__index">01 &mdash; 02 items</span>
            <span>
                <span class="tile__title">Electronics</span>
                <span class="tile__note" style="display:block;">Cameras and audio for daily use.</span>
            </span>
            <span class="tile__arrow">Shop electronics</span>
        </a>
        <a class="tile" href="${pageContext.request.contextPath}/catalog/products?category=Footwear">
            <span class="tile__index">02 &mdash; 01 item</span>
            <span>
                <span class="tile__title">Footwear</span>
                <span class="tile__note" style="display:block;">One trainer, built for the long road.</span>
            </span>
            <span class="tile__arrow">Shop footwear</span>
        </a>
        <a class="tile" href="${pageContext.request.contextPath}/catalog/products?category=Home">
            <span class="tile__index">03 &mdash; 03 items</span>
            <span>
                <span class="tile__title">Home</span>
                <span class="tile__note" style="display:block;">Seating, textiles, and the morning bottle.</span>
            </span>
            <span class="tile__arrow">Shop home</span>
        </a>
    </div>
</section>

<section class="section">
    <div class="section-head">
        <h2 class="section-title">How we stock the shelf</h2>
        <span class="result-count">Updated this week</span>
    </div>

    <div class="split">
        <div class="split__media">
            <model-viewer
                    src="https://cdn.jsdelivr.net/gh/KhronosGroup/glTF-Sample-Assets@main/Models/SheenChair/glTF-Binary/SheenChair.glb"
                    alt="Woven Lounge Chair, interactive 3D model"
                    camera-controls
                    disable-zoom
                    auto-rotate
                    rotation-per-second="12deg"
                    shadow-intensity="0.7"
                    exposure="1"
                    environment-image="neutral"
                    interaction-prompt="none"
                    loading="lazy"
                    reveal="auto"
                    camera-orbit="35deg 72deg 110%">
                <div class="model-skeleton" slot="poster" aria-hidden="true"></div>
                <div class="model-progress" slot="progress-bar">
                    <div class="model-progress__bar" data-progress-bar></div>
                </div>
            </model-viewer>
            <div class="model-fallback">
                The chair preview is unavailable. Browse the collection for full details.
            </div>
        </div>

        <div class="split__list">
            <div class="split__item">
                <h3>Small runs, not seasonal drops</h3>
                <p>We buy in quantities we can inspect by hand. When something sells out, it
                    returns only if the maker can build it again to the same standard.</p>
            </div>
            <div class="split__item">
                <h3>Repair before replacement</h3>
                <p>Every object ships with a parts sheet and a two-year repair guarantee. Send it
                    back and we will fix it at the bench, or tell you honestly that it is finished.</p>
            </div>
            <div class="split__item">
                <h3>Prices that include the boring parts</h3>
                <p>Duties, packaging, and carbon-balanced shipping are already in the number you
                    see. No surprises at checkout, no membership required.</p>
            </div>
        </div>
    </div>

    <div class="service-strip">
        <div class="service-strip__item">
            <h3>Free shipping over $75</h3>
            <p>Carbon-balanced, tracked, and packed in recycled board.</p>
        </div>
        <div class="service-strip__item">
            <h3>30-day returns</h3>
            <p>Use it at home first. If it does not fit the room, send it back.</p>
        </div>
        <div class="service-strip__item">
            <h3>Two-year repairs</h3>
            <p>Parts and labour covered on every item in the collection.</p>
        </div>
        <div class="service-strip__item">
            <h3>Talk to a person</h3>
            <p>Weekdays, 9&ndash;5 Pacific. A real bench technician replies.</p>
        </div>
    </div>
</section>

<section class="dev-corner" aria-label="Developer diagnostics">
    <div class="dev-corner__head">
        <span class="dev-corner__title">Developer corner &middot; servlet diagnostics</span>
        <div class="dev-corner__actions">
            <button type="button" class="btn btn--ghost btn--sm" data-ping-url="${pageContext.request.contextPath}/hello">
                Ping /hello
            </button>
            <button type="button" class="btn btn--ghost btn--sm" data-ping-url="${pageContext.request.contextPath}/hello-servlet">
                Ping /hello-servlet
            </button>
            <button type="button" class="btn btn--ghost btn--sm" data-ping-url="${pageContext.request.contextPath}/goodbye">
                Ping /goodbye
            </button>
        </div>
    </div>
    <pre id="ping-output">&gt; Ready. Choose an endpoint to check the servlet container.</pre>
</section>

<jsp:include page="/WEB-INF/views/footer.jsp" />
