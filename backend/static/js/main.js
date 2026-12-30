/* ================================================================
   M/S. SOTOTA MACHINERIES STORE — main.js
   ================================================================ */

// ── MOBILE NAV ────────────────────────────────────────────────────────
function toggleMob() {
  const m = document.getElementById('mobnav');
  const b = document.getElementById('hbtn');
  if (!m) return;
  const open = m.classList.toggle('open');
  if (b) b.setAttribute('aria-expanded', open);
}
function closeMob() {
  const m = document.getElementById('mobnav');
  const b = document.getElementById('hbtn');
  if (m) m.classList.remove('open');
  if (b) b.setAttribute('aria-expanded', 'false');
}

// ── SCROLL REVEAL ─────────────────────────────────────────────────────
function initReveal() {
  const obs = new IntersectionObserver(entries => {
    entries.forEach(e => {
      if (e.isIntersecting) {
        e.target.classList.add('in-view');
        obs.unobserve(e.target);
      }
    });
 }, { threshold: 0.05, rootMargin: '0px 0px -30px 0px' });
  document.querySelectorAll('.reveal').forEach(el => obs.observe(el));
}

// ── SUB-TAB SWITCH ────────────────────────────────────────────────────
function switchTab(btn, panelId) {
  const scope = btn.closest('section') || document;
  scope.querySelectorAll('.sub-tab').forEach(b => b.classList.remove('active'));
  scope.querySelectorAll('.sub-panel').forEach(p => p.classList.remove('active'));
  btn.classList.add('active');
  const panel = document.getElementById(panelId);
  if (panel) panel.classList.add('active');
  setTimeout(initReveal, 80);
}

// ── PRODUCT SEARCH/FILTER ─────────────────────────────────────────────
function filterProducts() {
  const q     = (document.getElementById('srch')?.value || '').toLowerCase();
  const badge = document.getElementById('badge-filter')?.value || '';
  document.querySelectorAll('.prod-card').forEach(card => {
    const name  = `${card.dataset.name || ''} ${card.dataset.nameBn || ''}`.toLowerCase();
    const brand = `${card.dataset.brand || ''} ${card.dataset.brandBn || ''}`.toLowerCase();
    const model = (card.dataset.model || '').toLowerCase();
    const b     = card.dataset.badge || '';
    const matchQ = !q    || name.includes(q) || brand.includes(q) || model.includes(q);
    const matchB = !badge || b.toLowerCase() === badge.toLowerCase();
    card.style.display = (matchQ && matchB) ? '' : 'none';
  });
}

// ── ADMIN: Image preview ──────────────────────────────────────────────
function previewImage(input) {
  const preview = document.getElementById('img-preview');
  if (!preview) return;
  const file = input.files[0];
  if (file) {
    const reader = new FileReader();
    reader.onload = e => {
      preview.src = e.target.result;
      preview.style.display = 'block';
    };
    reader.readAsDataURL(file);
  }
}

function previewImageUrl() {
  const url     = document.getElementById('image_url')?.value.trim();
  const preview = document.getElementById('img-preview-url');
  if (!preview || !url) return;
  preview.src   = url;
  preview.style.display = 'block';
  preview.onerror = () => { preview.style.display = 'none'; };
}

// ── ADMIN: Toggle product active/inactive via AJAX ────────────────────
function toggleProduct(pid, btn) {
  fetch(`/admin/products/toggle/${pid}`, { method: 'POST', headers: { 'X-CSRFToken': document.querySelector('meta[name="csrf-token"]')?.content || '' } })
    .then(r => r.json())
    .then(data => {
      const label = btn.nextElementSibling;
      if (data.is_active) {
        btn.checked = true;
        if (label) label.textContent = 'Visible';
      } else {
        btn.checked = false;
        if (label) label.textContent = 'Hidden';
      }
    })
    .catch(() => alert('Failed to update. Please try again.'));
}

// ── ADMIN: Confirm delete ─────────────────────────────────────────────
function confirmDelete(name) {
  return confirm(`Delete "${name}"?\n\nThis cannot be undone.`);
}

// ── FLASH MESSAGE AUTO-DISMISS ────────────────────────────────────────
function initFlashDismiss() {
  document.querySelectorAll('.alert').forEach(el => {
    setTimeout(() => {
      el.style.transition = 'opacity .4s';
      el.style.opacity = '0';
      setTimeout(() => el.remove(), 400);
    }, 5000);
  });
}

// ── INIT ──────────────────────────────────────────────────────────────
document.addEventListener('DOMContentLoaded', () => {
  initReveal();
  initFlashDismiss();

  // Pre-fill the Pre-Book request form from a selected admin offer.
  document.querySelectorAll('[data-prefill-product]').forEach(link => {
    link.addEventListener('click', () => {
      const name = document.querySelector('#booking-form input[name="product_name"]');
      const category = document.querySelector('#booking-form select[name="product_category"]');
      const description = document.querySelector('#booking-form textarea[name="product_description"]');
      if (name) name.value = document.documentElement.lang === 'bn' ? (link.dataset.prefillProductBn || link.dataset.prefillProduct || '') : (link.dataset.prefillProduct || '');
      if (category && link.dataset.prefillCategory) {
        const wanted = link.dataset.prefillCategory.trim().toLowerCase();
        const option = Array.from(category.options).find(item => item.text.trim().toLowerCase() === wanted || item.value.toLowerCase() === wanted);
        if (option) category.value = option.value;
      }
      if (description) description.value = document.documentElement.lang === 'bn' ? (link.dataset.prefillDescriptionBn || link.dataset.prefillDescription || '') : (link.dataset.prefillDescription || '');
    });
  });

  // Close mobile nav when clicking outside
  document.addEventListener('click', e => {
    const mob = document.getElementById('mobnav');
    const btn = document.getElementById('hbtn');
    if (mob && mob.classList.contains('open') && !mob.contains(e.target) && btn && !btn.contains(e.target)) {
      closeMob();
    }
  });
});


// Accessible store-image lightbox: the complete banner is shown without cropping.
document.addEventListener('DOMContentLoaded', () => {
  const dialog = document.getElementById('store-banner-dialog');
  const opener = document.querySelector('.store-banner-open');
  if (!dialog || !opener || typeof dialog.showModal !== 'function') return;
  opener.addEventListener('click', () => dialog.showModal());
  dialog.addEventListener('click', (event) => {
    if (event.target === dialog) dialog.close();
  });
  document.addEventListener('keydown', (event) => {
    if (event.key === 'Escape' && dialog.open) dialog.close();
  });
});
