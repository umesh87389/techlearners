(function () {
  const ADMIN_HOST = 'admin.techlearners.in';
  const ADMIN_LOGIN_PATH = '/pages/admin/admin-login.html';
  const ADMIN_PATH_PREFIX = '/pages/admin/';
  const host = location.hostname.toLowerCase();
  const path = location.pathname;

  if (host === ADMIN_HOST && !path.startsWith(ADMIN_PATH_PREFIX)) {
    // GitHub Pages serves one custom domain (www); admin.* is only a registrar
    // forward, so always land on the www admin login (admin-host paths 404).
    location.replace(`https://www.techlearners.in${ADMIN_LOGIN_PATH}`);
    return;
  }
})();
