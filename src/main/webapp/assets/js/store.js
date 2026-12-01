/*
 * Northline Supply Co. — storefront behaviour
 * Progressive enhancement only: every form still works without JavaScript.
 */
(() => {
    const contextMeta = document.querySelector('meta[name="ctx-path"]');
    const ctx = contextMeta ? contextMeta.content : '';
    const reduceMotion = window.matchMedia('(prefers-reduced-motion: reduce)').matches;

    /* ------------------------------------------------------------------
       1. Toast notifications
       ------------------------------------------------------------------ */
    function showToast(message, actionHref, actionLabel) {
        const stack = document.getElementById('toast-stack');
        if (!stack) return;
        const toast = document.createElement('div');
        toast.className = 'toast';
        toast.setAttribute('role', 'status');

        const text = document.createElement('span');
        text.textContent = message;
        toast.appendChild(text);

        if (actionHref && actionLabel) {
            const link = document.createElement('a');
            link.href = actionHref;
            link.className = 'toast__action';
            link.textContent = actionLabel;
            toast.appendChild(link);
        }

        stack.appendChild(toast);
        window.setTimeout(() => {
            toast.style.transition = 'opacity 200ms ease, transform 200ms ease';
            toast.style.opacity = '0';
            toast.style.transform = 'translateY(6px)';
            window.setTimeout(() => toast.remove(), 220);
        }, 3400);
    }

    /* ------------------------------------------------------------------
       2. 3D model loading states
       ------------------------------------------------------------------ */
    function shellFor(element) {
        return element.closest('.product-media, .detail-stage, .hero__stage, .split__media');
    }

    document.querySelectorAll('model-viewer').forEach((viewer) => {
        const shell = shellFor(viewer);
        const bar = shell ? shell.querySelector('[data-progress-bar]') : null;

        viewer.addEventListener('progress', (event) => {
            if (!bar) return;
            const detail = event.detail || {};
            const progress = Number(detail.totalProgress);
            if (Number.isFinite(progress)) {
                bar.style.width = `${Math.min(100, Math.max(0, progress * 100))}%`;
            }
        });

        viewer.addEventListener('load', () => {
            viewer.classList.add('is-ready');
            viewer.setAttribute('data-loaded', 'true');
            if (bar) bar.style.width = '100%';
        });

        viewer.addEventListener('error', () => {
            if (shell) shell.classList.add('has-model-error');
        });
    });

    /* ------------------------------------------------------------------
       3. Detail page: camera presets, reset, rotation toggle
       ------------------------------------------------------------------ */
    const detailViewer = document.getElementById('detail-model');
    if (detailViewer) {
        const defaultOrbit = detailViewer.getAttribute('camera-orbit') || '32deg 72deg 108%';
        const presetButtons = Array.from(document.querySelectorAll('[data-camera-preset]'));
        const resetButton = document.querySelector('[data-camera-reset]');
        const rotateButton = document.querySelector('[data-rotate-toggle]');

        const applyOrbit = (orbit, activeButton) => {
            detailViewer.setAttribute('camera-orbit', orbit);
            if (typeof detailViewer.jumpCameraToGoal === 'function') {
                detailViewer.jumpCameraToGoal();
            }
            presetButtons.forEach((button) => button.classList.remove('is-active'));
            if (activeButton) activeButton.classList.add('is-active');
        };

        presetButtons.forEach((button) => {
            button.addEventListener('click', () => applyOrbit(button.dataset.cameraPreset, button));
        });

        resetButton?.addEventListener('click', () => {
            applyOrbit(defaultOrbit, null);
            resetButton.classList.add('is-active');
            window.setTimeout(() => resetButton.classList.remove('is-active'), 600);
        });

        detailViewer.addEventListener('dblclick', () => applyOrbit(defaultOrbit, null));

        if (rotateButton) {
            const setRotateState = (paused) => {
                if (paused) {
                    detailViewer.removeAttribute('auto-rotate');
                } else {
                    detailViewer.setAttribute('auto-rotate', '');
                }
                rotateButton.textContent = paused ? 'Resume rotation' : 'Pause rotation';
                rotateButton.setAttribute('aria-pressed', String(paused));
            };
            rotateButton.addEventListener('click', () => {
                setRotateState(detailViewer.hasAttribute('auto-rotate'));
            });
            setRotateState(false);
        }

        if (reduceMotion) {
            detailViewer.removeAttribute('auto-rotate');
            if (rotateButton) {
                rotateButton.textContent = 'Resume rotation';
                rotateButton.setAttribute('aria-pressed', 'true');
            }
        }
    }

    /* ------------------------------------------------------------------
       4. Async add-to-cart (falls back to a normal POST)
       ------------------------------------------------------------------ */
    function readCartCount(html) {
        const doc = new DOMParser().parseFromString(html, 'text/html');
        return doc.getElementById('cart-count')?.textContent?.trim() || null;
    }

    function paintCartCount(value) {
        document.querySelectorAll('[data-cart-count]').forEach((badge) => {
            badge.textContent = value;
            badge.classList.remove('pulse');
            void badge.offsetWidth;
            badge.classList.add('pulse');
        });
    }

    document.querySelectorAll('form[data-async-cart="true"]').forEach((form) => {
        form.addEventListener('submit', async (event) => {
            event.preventDefault();
            const button = form.querySelector('button[type="submit"]');
            const label = button ? button.textContent : '';
            if (button) {
                button.disabled = true;
                button.textContent = 'Adding…';
            }

            try {
                const body = new URLSearchParams(new FormData(form));
                const response = await fetch(form.action, {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                    body: body.toString(),
                    credentials: 'same-origin'
                });
                if (!response.ok) throw new Error('Add to cart failed');

                const html = await response.text();
                const serverCount = readCartCount(html);
                const badge = document.querySelector('[data-cart-count]');
                const nextCount = serverCount
                    || String(Number(badge?.textContent || '0') + 1);
                paintCartCount(nextCount);

                const productName = form.dataset.productName || 'Object';
                showToast(`Added “${productName}” to your bag`, `${ctx}/cart`, 'Open bag');
            } catch (error) {
                form.submit();
            } finally {
                if (button) {
                    button.disabled = false;
                    button.textContent = label;
                }
            }
        });
    });

    /* ------------------------------------------------------------------
       5. Catalog search + sort
       ------------------------------------------------------------------ */
    const grid = document.getElementById('catalog-grid');
    const searchInput = document.getElementById('catalog-search');
    const sortSelect = document.getElementById('catalog-sort');
    const emptyFilter = document.getElementById('catalog-empty-filter');
    const resultCount = document.getElementById('catalog-result-count');

    if (grid && (searchInput || sortSelect)) {
        const cards = Array.from(grid.querySelectorAll('.product-card'));
        const noteTile = grid.querySelector('.grid-note');

        const applyFilterAndSort = () => {
            const query = (searchInput?.value || '').trim().toLowerCase();
            const sortBy = sortSelect?.value || 'default';

            const sorted = [...cards].sort((a, b) => {
                const priceA = parseFloat(a.dataset.price || '0');
                const priceB = parseFloat(b.dataset.price || '0');
                const nameA = (a.dataset.name || '').toLowerCase();
                const nameB = (b.dataset.name || '').toLowerCase();
                const idA = parseInt(a.dataset.id || '0', 10);
                const idB = parseInt(b.dataset.id || '0', 10);

                if (sortBy === 'price-asc') return priceA - priceB;
                if (sortBy === 'price-desc') return priceB - priceA;
                if (sortBy === 'name-asc') return nameA.localeCompare(nameB);
                return idA - idB;
            });

            let visible = 0;
            sorted.forEach((card) => {
                const haystack = `${card.dataset.name || ''} ${card.dataset.category || ''}`.toLowerCase();
                const matches = !query || haystack.includes(query);
                card.style.display = matches ? '' : 'none';
                if (matches) visible += 1;
                grid.insertBefore(card, noteTile);
            });

            if (noteTile) {
                noteTile.style.display = visible === cards.length ? '' : 'none';
            }
            if (emptyFilter) {
                emptyFilter.style.display = visible === 0 ? 'block' : 'none';
            }
            if (resultCount) {
                resultCount.textContent = `${visible} object${visible === 1 ? '' : 's'}`;
            }
        };

        searchInput?.addEventListener('input', applyFilterAndSort);
        sortSelect?.addEventListener('change', applyFilterAndSort);

        document.querySelector('[data-clear-filters]')?.addEventListener('click', () => {
            if (new URLSearchParams(window.location.search).has('category')) {
                window.location.href = `${ctx}/catalog/products`;
                return;
            }
            if (searchInput) searchInput.value = '';
            if (sortSelect) sortSelect.value = 'default';
            applyFilterAndSort();
            searchInput?.focus();
        });

        document.addEventListener('keydown', (event) => {
            const target = document.activeElement;
            const typing = target && ['INPUT', 'TEXTAREA', 'SELECT'].includes(target.tagName);
            if (event.key === '/' && !typing) {
                event.preventDefault();
                searchInput?.focus();
            }
            if (event.key === 'Escape' && target === searchInput) {
                searchInput.value = '';
                applyFilterAndSort();
            }
        });
    }

    /* ------------------------------------------------------------------
       6. Product detail tabs
       ------------------------------------------------------------------ */
    document.querySelectorAll('[data-tab-target]').forEach((tab) => {
        tab.addEventListener('click', () => {
            document.querySelectorAll('[data-tab-target]').forEach((other) => {
                other.classList.remove('is-active');
                other.setAttribute('aria-selected', 'false');
            });
            document.querySelectorAll('.spec-panel').forEach((panel) => {
                panel.classList.remove('is-active');
            });
            tab.classList.add('is-active');
            tab.setAttribute('aria-selected', 'true');
            document.getElementById(tab.dataset.tabTarget)?.classList.add('is-active');
        });
    });

    /* ------------------------------------------------------------------
       7. Checkout inline validation
       ------------------------------------------------------------------ */
    const checkoutForm = document.querySelector('[data-checkout-form]');
    if (checkoutForm) {
        const fields = Array.from(checkoutForm.querySelectorAll('[required]'));

        const validateField = (input) => {
            const wrapper = input.closest('.field');
            const errorNode = wrapper?.querySelector('.field__error');
            const valid = input.value.trim() !== '' && input.checkValidity();

            wrapper?.classList.toggle('is-invalid', !valid);
            input.setAttribute('aria-invalid', String(!valid));
            if (errorNode) {
                errorNode.textContent = valid ? '' : (input.dataset.errorMessage || 'This field is required.');
            }
            return valid;
        };

        fields.forEach((input) => {
            input.addEventListener('blur', () => {
                if (input.value.trim() !== '') validateField(input);
            });
            input.addEventListener('input', () => {
                if (input.closest('.field')?.classList.contains('is-invalid')) validateField(input);
            });
        });

        checkoutForm.addEventListener('submit', (event) => {
            const results = fields.map(validateField);
            if (results.includes(false)) {
                event.preventDefault();
                fields.find((input) => !validateField(input))?.focus();
            }
        });
    }

    /* ------------------------------------------------------------------
       8. Servlet diagnostics (developer corner on the home page)
       ------------------------------------------------------------------ */
    const pingOutput = document.getElementById('ping-output');
    document.querySelectorAll('[data-ping-url]').forEach((button) => {
        button.addEventListener('click', async () => {
            const url = button.dataset.pingUrl;
            if (!pingOutput) return;
            pingOutput.textContent = `> GET ${url} …`;
            const started = performance.now();
            try {
                const response = await fetch(url, { credentials: 'same-origin' });
                const text = (await response.text()).trim();
                const elapsed = Math.round(performance.now() - started);
                pingOutput.textContent = `> HTTP ${response.status} in ${elapsed} ms — ${url}\n${text}`;
            } catch (error) {
                pingOutput.textContent = `> Request failed for ${url}\n${error}`;
            }
        });
    });
})();
