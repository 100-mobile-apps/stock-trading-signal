window.initializeAdminNavigation = () => {
  const shell = document.querySelector('.platform-admin');
  const sidebar = shell?.querySelector(':scope > .side');
  if (!sidebar || shell.dataset.adminNavigationReady) return;
  shell.dataset.adminNavigationReady = 'true';
  sidebar.id ||= 'admin-navigation';
  window.adminNavigationController?.abort();
  const controller = new AbortController();
  window.adminNavigationController = controller;
  const listenerOptions = { signal: controller.signal };
  sidebar.setAttribute('aria-label', 'Admin navigation');
  const toggle = document.createElement('button');
  toggle.type = 'button';
  toggle.className = 'admin-menu-toggle';
  toggle.textContent = 'Menu';
  toggle.setAttribute('aria-controls', sidebar.id);
  toggle.setAttribute('aria-expanded', 'false');
  const overlay = document.createElement('button');
  overlay.type = 'button';
  overlay.className = 'admin-menu-overlay';
  overlay.setAttribute('aria-label', 'Close admin menu');
  overlay.tabIndex = -1;
  shell.prepend(toggle, overlay);
  const mobile = window.matchMedia('(max-width: 900px)');
  const setOpen = (open, restoreFocus = false) => {
    shell.classList.toggle('admin-menu-open', open);
    toggle.setAttribute('aria-expanded', String(open));
    toggle.textContent = open ? 'Close' : 'Menu';
    sidebar.inert = mobile.matches && !open;
    if (open) sidebar.querySelector('a, button')?.focus();
    if (restoreFocus) toggle.focus();
  };
  toggle.addEventListener('click', () => setOpen(!shell.classList.contains('admin-menu-open')), listenerOptions);
  overlay.addEventListener('click', () => setOpen(false, true), listenerOptions);
  document.addEventListener('keydown', (event) => {
    if (!shell.classList.contains('admin-menu-open')) return;
    if (event.key === 'Escape') setOpen(false, true);
    if (event.key === 'Tab' && mobile.matches) {
      const focusable = [toggle, ...sidebar.querySelectorAll('a[href], button, input, select, textarea')].filter(el => !el.disabled && el.getClientRects().length);
      const first = focusable[0];
      const last = focusable[focusable.length - 1];
      if (event.shiftKey && document.activeElement === first) {
        event.preventDefault();
        last?.focus();
      } else if (!event.shiftKey && document.activeElement === last) {
        event.preventDefault();
        first?.focus();
      }
    }
  }, listenerOptions);
  sidebar.addEventListener('click', event => {
    if (mobile.matches && event.target.closest('a')) setOpen(false);
  }, listenerOptions);
  mobile.addEventListener('change', () => setOpen(false), listenerOptions);
  setOpen(false);
};
window.initializeAdminNavigation();
