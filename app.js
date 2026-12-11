(function () {
  var b = document.querySelector('meta[name="grid-build"]');
  var n = b ? b.content : '?';
  var el = document.getElementById('n');
  if (el) el.textContent = n;
  window.__build = parseInt(n, 10) || 0;

  var btn = document.getElementById('ping');
  if (btn) btn.onclick = function () {
    var t = performance.now();
    fetch(location.href, { cache: 'no-store' }).then(function () {
      btn.textContent = 'pong · ' + Math.round(performance.now() - t) + 'ms';
    });
  };
})();
