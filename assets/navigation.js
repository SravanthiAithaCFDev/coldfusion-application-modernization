// Small disclosure navigation: no external libraries or browser plugins.
(() => {
  const button = document.querySelector('.submenu-toggle');
  const menu = document.getElementById('projects-submenu');
  if (!button || !menu) return;
  const setOpen = (open) => {
    button.setAttribute('aria-expanded', String(open));
    menu.hidden = !open;
  };
  button.addEventListener('click', () => {
    setOpen(button.getAttribute('aria-expanded') !== 'true');
  });
  document.addEventListener('keydown', (event) => {
    if (event.key === 'Escape' && button.getAttribute('aria-expanded') === 'true') {
      setOpen(false);
      button.focus();
    }
  });
  document.addEventListener('click', (event) => {
    if (!button.parentElement.contains(event.target)) setOpen(false);
  });
})();
