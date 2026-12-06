/* Creative Brights Technology — administration interactions */
(function () {
  'use strict';

  const doc = document;

  /* Sidebar toggle for small screens */
  const sidebar = doc.getElementById('adminSidebar');
  const backdrop = doc.getElementById('sidebarBackdrop');
  const toggle = doc.getElementById('adminToggle');

  const openSidebar = () => {
    if (!sidebar) return;
    sidebar.classList.add('open');
    if (backdrop) backdrop.classList.add('show');
  };
  const closeSidebar = () => {
    if (!sidebar) return;
    sidebar.classList.remove('open');
    if (backdrop) backdrop.classList.remove('show');
  };

  if (toggle) toggle.addEventListener('click', () => {
    if (sidebar && sidebar.classList.contains('open')) closeSidebar(); else openSidebar();
  });
  if (backdrop) backdrop.addEventListener('click', closeSidebar);
  doc.addEventListener('keydown', (e) => { if (e.key === 'Escape') closeSidebar(); });

  /* Confirm destructive actions */
  doc.querySelectorAll('[data-confirm]').forEach((form) => {
    form.addEventListener('submit', (e) => {
      const message = form.getAttribute('data-confirm') || 'Are you sure you want to continue?';
      if (!window.confirm(message)) e.preventDefault();
    });
  });

  /* Auto slug */
  doc.querySelectorAll('[data-slug-source]').forEach((source) => {
    const targetId = source.getAttribute('data-slug-source');
    const target = doc.getElementById(targetId);
    if (!target) return;
    let touched = target.value.trim().length > 0;

    const slugify = (value) => value
      .toString()
      .normalize('NFKD')
      .replace(/[\u0300-\u036f]/g, '')
      .toLowerCase()
      .trim()
      .replace(/[^a-z0-9\s-]/g, '')
      .replace(/[\s_-]+/g, '-')
      .replace(/^-+|-+$/g, '');

    target.addEventListener('input', () => { touched = target.value.trim().length > 0; });
    source.addEventListener('input', () => {
      if (!touched) target.value = slugify(source.value);
    });
  });

  /* Image previews */
  doc.querySelectorAll('[data-image-input]').forEach((input) => {
    const previewId = input.getAttribute('data-image-input');
    const preview = doc.getElementById(previewId);
    if (!preview) return;

    input.addEventListener('change', () => {
      const file = input.files && input.files[0];
      if (!file) return;
      const reader = new FileReader();
      reader.onload = (event) => {
        preview.innerHTML = '<img src="' + event.target.result + '" alt="Selected image preview">';
      };
      reader.readAsDataURL(file);
    });
  });

  /* Settings tabs */
  const settingsTabs = doc.querySelectorAll('[data-settings-tab]');
  if (settingsTabs.length) {
    settingsTabs.forEach((tab) => {
      tab.addEventListener('click', () => {
        const target = tab.getAttribute('data-settings-tab');
        settingsTabs.forEach((item) => item.classList.remove('active'));
        doc.querySelectorAll('.settings-pane').forEach((pane) => pane.classList.remove('active'));
        tab.classList.add('active');
        const pane = doc.getElementById(target);
        if (pane) pane.classList.add('active');
        try { localStorage.setItem('cb-admin-settings-tab', target); } catch (e) { /* ignore */ }
      });
    });

    try {
      const saved = localStorage.getItem('cb-admin-settings-tab');
      const savedTab = saved ? doc.querySelector('[data-settings-tab="' + saved + '"]') : null;
      if (savedTab) savedTab.click();
    } catch (e) { /* ignore */ }
  }

  /* Dismiss flash messages */
  doc.querySelectorAll('[data-dismiss-alert]').forEach((btn) => {
    btn.addEventListener('click', () => {
      const alert = btn.closest('.alert');
      if (alert) alert.remove();
    });
  });

  /* Password visibility */
  doc.querySelectorAll('[data-toggle-password]').forEach((btn) => {
    btn.addEventListener('click', () => {
      const input = doc.getElementById(btn.getAttribute('data-toggle-password'));
      if (!input) return;
      const isPassword = input.type === 'password';
      input.type = isPassword ? 'text' : 'password';
      btn.innerHTML = isPassword ? '<i class="bi bi-eye-slash"></i>' : '<i class="bi bi-eye"></i>';
    });
  });

  /* Upload input label */
  doc.querySelectorAll('[data-file-input]').forEach((input) => {
    const label = doc.getElementById(input.getAttribute('data-file-input'));
    input.addEventListener('change', () => {
      if (!label) return;
      const count = input.files ? input.files.length : 0;
      label.textContent = count > 1 ? count + ' files selected' : (input.files && input.files[0] ? input.files[0].name : 'Choose files');
    });
  });

  /* Copy to clipboard */
  doc.querySelectorAll('[data-copy]').forEach((btn) => {
    btn.addEventListener('click', async () => {
      const value = btn.getAttribute('data-copy');
      if (!value) return;
      try {
        await navigator.clipboard.writeText(value);
        const original = btn.innerHTML;
        btn.innerHTML = '<i class="bi bi-check2"></i>';
        setTimeout(() => { btn.innerHTML = original; }, 1400);
      } catch (e) { /* clipboard unavailable */ }
    });
  });

  /* Lightweight rich text editor for long-form content */
  doc.querySelectorAll('textarea[data-rich-editor]').forEach((textarea) => {
    if (textarea.dataset.richReady) return;
    textarea.dataset.richReady = 'true';

    const editor = doc.createElement('div');
    editor.className = 'rich-editor';

    const toolbar = doc.createElement('div');
    toolbar.className = 'rich-editor-toolbar';
    toolbar.setAttribute('role', 'toolbar');
    toolbar.setAttribute('aria-label', 'Text formatting');

    const buttons = [
      ['bold', 'B', 'Bold', 'bold'],
      ['italic', 'I', 'Italic', 'italic'],
      ['underline', 'U', 'Underline', 'underline'],
      ['formatBlock', 'H2', 'Heading 2', 'h2'],
      ['formatBlock', 'H3', 'Heading 3', 'h3'],
      ['formatBlock', 'P', 'Paragraph', 'p'],
      ['insertUnorderedList', 'List', 'Bulleted list', 'ul'],
      ['insertOrderedList', '1. List', 'Numbered list', 'ol'],
      ['formatBlock', 'Quote', 'Blockquote', 'blockquote'],
      ['createLink', 'Link', 'Insert link', 'link'],
      ['unlink', 'Unlink', 'Remove link', 'unlink'],
      ['removeFormat', 'Clear', 'Clear formatting', 'remove'],
      ['undo', 'Undo', 'Undo', 'undo'],
      ['redo', 'Redo', 'Redo', 'redo'],
    ];

    buttons.forEach(([command, label, title, value]) => {
      const button = doc.createElement('button');
      button.type = 'button';
      button.dataset.command = command;
      button.dataset.value = value;
      button.title = title;
      button.setAttribute('aria-label', title);
      button.innerHTML = '<span>' + label + '</span>';
      toolbar.appendChild(button);
    });

    const surface = doc.createElement('div');
    surface.className = 'rich-editor-surface';
    surface.contentEditable = 'true';
    surface.setAttribute('role', 'textbox');
    surface.setAttribute('aria-multiline', 'true');
    surface.setAttribute('aria-label', textarea.getAttribute('aria-label') || 'Rich text content');
    surface.innerHTML = textarea.value.trim() || '<p><br></p>';

    const required = textarea.required;
    if (required) {
      textarea.removeAttribute('required');
      textarea.dataset.richRequired = 'true';
    }

    textarea.classList.add('rich-editor-source');
    textarea.parentNode.insertBefore(editor, textarea);
    editor.appendChild(toolbar);
    editor.appendChild(surface);
    editor.appendChild(textarea);

    const sync = () => {
      textarea.value = surface.innerHTML.trim();
    };

    const runCommand = (command, value) => {
      surface.focus();
      if (command === 'createLink') {
        const url = window.prompt('Link URL');
        if (url) doc.execCommand('createLink', false, url);
      } else if (command === 'formatBlock') {
        doc.execCommand('formatBlock', false, value);
      } else {
        doc.execCommand(command, false, null);
      }
      sync();
    };

    toolbar.addEventListener('mousedown', (e) => {
      if (e.target.closest('button')) e.preventDefault();
    });

    toolbar.addEventListener('click', (e) => {
      const button = e.target.closest('button');
      if (!button) return;
      runCommand(button.dataset.command, button.dataset.value);
    });

    surface.addEventListener('input', sync);
    surface.addEventListener('blur', sync);

    const form = textarea.closest('form');
    if (form) {
      form.addEventListener('submit', (e) => {
        sync();
        if (textarea.dataset.richRequired === 'true' && !surface.textContent.trim() && !surface.querySelector('img')) {
          e.preventDefault();
          surface.classList.add('is-invalid');
          surface.focus();
        }
      });
    }
  });

  /* Bootstrap tooltips */
  if (window.bootstrap) {
    doc.querySelectorAll('[data-bs-toggle="tooltip"]').forEach((el) => new window.bootstrap.Tooltip(el));
  }
})();
