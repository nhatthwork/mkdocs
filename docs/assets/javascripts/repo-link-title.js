/* ============================================================
   Tooltip của link "M-invoice" trên thanh header (repo_url).
   Theme Zensical gắn sẵn title="Xem mã nguồn" (template nằm trong
   gói zensical, không override được bằng file) → đổi lại bằng JS.
   docs/assets/javascripts/repo-link-title.js
   ============================================================ */
(function () {
  'use strict';

  var TITLE = 'M-invoice';

  function fixTitle() {
    document.querySelectorAll('a.md-source').forEach(function (a) {
      a.title = TITLE;
    });
  }

  fixTitle();
  // Điều hướng instant: theme phát document$ sau mỗi lần đổi trang
  if (typeof window.document$ !== 'undefined' && window.document$.subscribe) {
    window.document$.subscribe(fixTitle);
  } else {
    document.addEventListener('DOMContentLoaded', fixTitle);
  }
})();
