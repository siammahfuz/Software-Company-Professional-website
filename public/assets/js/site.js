/* Creative Brights Technology — public interactions */
(function () {
  'use strict';

  const doc = document;
  const body = doc.body;

  /* ---------- Page loader ---------- */
  const loader = doc.getElementById('pageLoader');
  if (loader) {
    const hide = () => loader.classList.add('hide');
    if (sessionStorage.getItem('cb-visited')) {
      hide();
    } else {
      window.addEventListener('load', () => {
        setTimeout(hide, 350);
        sessionStorage.setItem('cb-visited', '1');
      });
      setTimeout(hide, 2600);
    }
  }

  /* ---------- Sticky header ---------- */
  const header = doc.getElementById('siteHeader');
  const onScrollHeader = () => {
    if (header) header.classList.toggle('is-stuck', window.scrollY > 8);
    const top = doc.getElementById('backTop');
    if (top) top.classList.toggle('show', window.scrollY > 600);
    const progress = doc.getElementById('scrollProgress');
    if (progress) {
      const h = doc.documentElement.scrollHeight - window.innerHeight;
      progress.style.width = (h > 0 ? (window.scrollY / h) * 100 : 0) + '%';
    }
  };
  window.addEventListener('scroll', onScrollHeader, { passive: true });
  onScrollHeader();

  /* ---------- Mobile drawer ---------- */
  const drawer = doc.getElementById('mobileDrawer');
  const openDrawer = () => {
    if (!drawer) return;
    drawer.classList.add('open');
    body.classList.add('menu-open');
    const first = drawer.querySelector('a, button');
    if (first) setTimeout(() => first.focus(), 250);
  };
  const closeDrawer = () => {
    if (!drawer) return;
    drawer.classList.remove('open');
    body.classList.remove('menu-open');
  };
  doc.querySelectorAll('[data-drawer-open]').forEach((btn) => btn.addEventListener('click', openDrawer));
  doc.querySelectorAll('[data-drawer-close]').forEach((btn) => btn.addEventListener('click', closeDrawer));
  if (drawer) {
    drawer.querySelectorAll('a').forEach((a) => a.addEventListener('click', (e) => {
      if (a.dataset.toggleSub) return;
      if (a.getAttribute('href') && a.getAttribute('href').startsWith('#')) closeDrawer();
    }));
  }
  doc.addEventListener('keydown', (e) => { if (e.key === 'Escape') closeDrawer(); });

  doc.querySelectorAll('[data-sub-toggle]').forEach((btn) => {
    btn.addEventListener('click', () => {
      const target = doc.getElementById(btn.getAttribute('data-sub-toggle'));
      if (target) target.classList.toggle('open');
    });
  });

  /* ---------- Reveal on scroll ---------- */
  const revealItems = doc.querySelectorAll('.reveal');
  if ('IntersectionObserver' in window && revealItems.length) {
    const observer = new IntersectionObserver((entries) => {
      entries.forEach((entry) => {
        if (entry.isIntersecting) {
          entry.target.classList.add('is-visible');
          observer.unobserve(entry.target);
        }
      });
    }, { threshold: 0.08, rootMargin: '0px 0px -40px 0px' });
    revealItems.forEach((el) => observer.observe(el));
  } else {
    revealItems.forEach((el) => el.classList.add('is-visible'));
  }

  /* ---------- Animated counters ---------- */
  const counters = doc.querySelectorAll('[data-count]');
  const animateCounter = (el) => {
    const target = parseInt(el.getAttribute('data-count'), 10) || 0;
    const duration = 1400;
    const start = performance.now();
    const tick = (now) => {
      const progress = Math.min((now - start) / duration, 1);
      const eased = 1 - Math.pow(1 - progress, 3);
      el.textContent = Math.round(target * eased).toString();
      if (progress < 1) requestAnimationFrame(tick);
    };
    requestAnimationFrame(tick);
  };
  if ('IntersectionObserver' in window && counters.length) {
    const cObserver = new IntersectionObserver((entries) => {
      entries.forEach((entry) => {
        if (entry.isIntersecting) {
          animateCounter(entry.target);
          cObserver.unobserve(entry.target);
        }
      });
    }, { threshold: 0.4 });
    counters.forEach((el) => cObserver.observe(el));
  } else {
    counters.forEach((el) => { el.textContent = el.getAttribute('data-count'); });
  }

  /* ---------- Back to top ---------- */
  const backTop = doc.getElementById('backTop');
  if (backTop) backTop.addEventListener('click', () => window.scrollTo({ top: 0, behavior: 'smooth' }));

  /* ---------- Internal anchor offset ---------- */
  doc.querySelectorAll('a[href^="#"]').forEach((link) => {
    link.addEventListener('click', (e) => {
      const id = link.getAttribute('href');
      if (!id || id === '#') return;
      const target = doc.querySelector(id);
      if (!target) return;
      e.preventDefault();
      const y = target.getBoundingClientRect().top + window.scrollY - 100;
      window.scrollTo({ top: y, behavior: 'smooth' });
      closeDrawer();
    });
  });

  /* ---------- Contact form (AJAX with graceful fallback) ---------- */
  const contactForm = doc.getElementById('contactForm');
  if (contactForm && window.fetch) {
    const alertSuccess = doc.getElementById('contactSuccess');
    const alertError = doc.getElementById('contactError');
    const alertErrorText = doc.getElementById('contactErrorText');
    const submitBtn = contactForm.querySelector('[type="submit"]');
    const originalHtml = submitBtn ? submitBtn.innerHTML : '';

    const clearFieldErrors = () => {
      contactForm.querySelectorAll('.is-invalid').forEach((el) => el.classList.remove('is-invalid'));
      contactForm.querySelectorAll('[data-field-error]').forEach((el) => { el.textContent = ''; });
    };

    contactForm.addEventListener('submit', async (e) => {
      e.preventDefault();
      if (!contactForm.checkValidity()) {
        contactForm.classList.add('was-validated');
        contactForm.reportValidity();
        return;
      }

      clearFieldErrors();
      if (alertSuccess) alertSuccess.classList.remove('show');
      if (alertError) alertError.classList.remove('show');
      if (submitBtn) {
        submitBtn.disabled = true;
        submitBtn.innerHTML = '<span class="spinner-border spinner-border-sm" role="status" aria-hidden="true"></span> Sending…';
      }

      try {
        const response = await fetch(contactForm.action, {
          method: 'POST',
          headers: {
            'Accept': 'application/json',
            'X-Requested-With': 'XMLHttpRequest',
            'X-CSRF-TOKEN': doc.querySelector('meta[name="csrf-token"]').content,
          },
          body: new FormData(contactForm),
        });

        const data = await response.json().catch(() => ({}));

        if (response.ok && data.success) {
          if (alertSuccess) {
            alertSuccess.classList.add('show');
            const msg = alertSuccess.querySelector('[data-success-text]');
            if (msg) msg.textContent = data.message || 'Thank you — your message has been received.';
            alertSuccess.scrollIntoView({ behavior: 'smooth', block: 'center' });
          }
          contactForm.reset();
          contactForm.classList.remove('was-validated');
        } else if (response.status === 422 && data.errors) {
          Object.keys(data.errors).forEach((field) => {
            const input = contactForm.querySelector('[name="' + field + '"]');
            if (input) {
              input.classList.add('is-invalid');
              const holder = contactForm.querySelector('[data-field-error-for="' + field + '"]');
              if (holder) holder.textContent = data.errors[field][0];
            }
          });
          if (alertError && alertErrorText) {
            alertErrorText.textContent = 'Please check the highlighted fields and try again.';
            alertError.classList.add('show');
            alertError.scrollIntoView({ behavior: 'smooth', block: 'center' });
          }
        } else {
          throw new Error(data.message || 'Unexpected response');
        }
      } catch (err) {
        if (alertError && alertErrorText) {
          alertErrorText.textContent = 'We could not send your message right now. Please try again or email us directly.';
          alertError.classList.add('show');
        }
      } finally {
        if (submitBtn) {
          submitBtn.disabled = false;
          submitBtn.innerHTML = originalHtml;
        }
      }
    });
  }

  /* ---------- Newsletter forms ---------- */
  doc.querySelectorAll('[data-newsletter-form]').forEach((form) => {
    const status = form.parentElement.querySelector('[data-newsletter-status]') || doc.getElementById('newsletterStatus');
    form.addEventListener('submit', async (e) => {
      if (!window.fetch) return;
      e.preventDefault();
      const email = form.querySelector('input[type="email"]');
      if (!email || !email.value) return;
      if (status) { status.textContent = 'Subscribing…'; status.style.color = '#6cbcff'; }
      const btn = form.querySelector('button');
      if (btn) btn.disabled = true;
      try {
        const response = await fetch(form.action, {
          method: 'POST',
          headers: {
            'Accept': 'application/json',
            'X-Requested-With': 'XMLHttpRequest',
            'X-CSRF-TOKEN': doc.querySelector('meta[name="csrf-token"]').content,
          },
          body: new FormData(form),
        });
        const data = await response.json().catch(() => ({}));
        if (response.ok && data.success) {
          if (status) { status.textContent = data.message || 'You are subscribed. Thank you!'; status.style.color = '#7ef0b5'; }
          form.reset();
        } else if (response.status === 422) {
          if (status) { status.textContent = (data.errors && data.errors.email) ? data.errors.email[0] : 'Please enter a valid email address.'; status.style.color = '#ffc4c4'; }
        } else {
          throw new Error();
        }
      } catch (err) {
        if (status) { status.textContent = 'Subscription failed. Please try again.'; status.style.color = '#ffc4c4'; }
      } finally {
        if (btn) btn.disabled = false;
      }
    });
  });

  /* ---------- Portfolio gallery lightbox ---------- */
  const lightbox = doc.getElementById('lightbox');
  if (lightbox) {
    const lightboxImg = lightbox.querySelector('img');
    doc.querySelectorAll('[data-lightbox]').forEach((item) => {
      item.addEventListener('click', () => {
        if (lightboxImg) lightboxImg.src = item.getAttribute('data-lightbox');
        lightbox.classList.add('open');
        body.style.overflow = 'hidden';
      });
    });
    const closeLightbox = () => {
      lightbox.classList.remove('open');
      body.style.overflow = '';
    };
    lightbox.querySelectorAll('[data-lightbox-close]').forEach((b) => b.addEventListener('click', closeLightbox));
    lightbox.addEventListener('click', (e) => { if (e.target === lightbox) closeLightbox(); });
    doc.addEventListener('keydown', (e) => { if (e.key === 'Escape') closeLightbox(); });
  }

  /* ---------- Copy link ---------- */
  doc.querySelectorAll('[data-copy-link]').forEach((btn) => {
    btn.addEventListener('click', async () => {
      try {
        await navigator.clipboard.writeText(window.location.href);
        const original = btn.innerHTML;
        btn.innerHTML = '<i class="bi bi-check2"></i>';
        setTimeout(() => { btn.innerHTML = original; }, 1600);
      } catch (e) { /* clipboard unavailable */ }
    });
  });

  /* ---------- Bootstrap tooltips ---------- */
  if (window.bootstrap) {
    doc.querySelectorAll('[data-bs-toggle="tooltip"]').forEach((el) => new bootstrap.Tooltip(el));
  }

  /* ---------- Responsive table wrappers ---------- */
  doc.querySelectorAll('[data-responsive-table]').forEach((table) => {
    if (!table.parentElement.classList.contains('table-responsive')) {
      const wrap = doc.createElement('div');
      wrap.className = 'table-responsive';
      table.parentNode.insertBefore(wrap, table);
      wrap.appendChild(table);
    }
  });
})();
