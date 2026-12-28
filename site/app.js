/* Language toggle + the try-it overlay that runs a real app build in a frame. */
(function () {
  var root = document.documentElement;
  var btn = document.getElementById("lang");
  var KEY = "ismael-apps-lang";

  function apply(lang) {
    var en = lang === "en";
    root.lang = en ? "en" : "ar";
    root.dir = en ? "ltr" : "rtl";
    document.querySelectorAll("[data-ar]").forEach(function (el) {
      if (el.querySelector("[data-ar]")) return;
      var v = el.getAttribute(en ? "data-en" : "data-ar");
      if (v) el.textContent = v;
    });
    document.title = en ? "Ismael Mohamed — Flutter apps" : "اسماعيل محمد — تطبيقات فلاتر";
    if (btn) {
      btn.textContent = en ? "ع" : "EN";
      btn.setAttribute("aria-label", en ? "التبديل للعربية" : "Switch to English");
    }
    try { localStorage.setItem(KEY, lang); } catch (e) {}
  }

  var saved = null;
  try { saved = localStorage.getItem(KEY); } catch (e) {}
  if (saved === "en") apply("en");
  if (btn) btn.addEventListener("click", function () { apply(root.lang === "ar" ? "en" : "ar"); });

  /* ---------- try-it overlay ---------- */

  var trial = document.getElementById("trial");
  var frame = document.getElementById("trial-frame");
  var nameEl = document.getElementById("trial-name");
  var openEl = document.getElementById("trial-open");
  var loadEl = document.getElementById("trial-load");

  var opener = null;

  function focusables() {
    return Array.prototype.slice.call(
      trial.querySelectorAll("a[href], button:not([disabled])")
    );
  }

  function open(src, name) {
    opener = document.activeElement;
    nameEl.textContent = name || "";
    openEl.href = src;
    loadEl.hidden = false;
    frame.src = src;
    trial.hidden = false;
    document.body.style.overflow = "hidden";
    var f = focusables();
    if (f.length) f[f.length - 1].focus();
  }

  function close() {
    trial.hidden = true;
    frame.src = "about:blank";
    document.body.style.overflow = "";
    if (opener && opener.focus) opener.focus();
    opener = null;
  }

  /* dialog-focus: keep Tab inside the open dialog */
  trial.addEventListener("keydown", function (e) {
    if (e.key !== "Tab" || trial.hidden) return;
    var f = focusables();
    if (!f.length) return;
    var first = f[0], last = f[f.length - 1];
    if (e.shiftKey && document.activeElement === first) { e.preventDefault(); last.focus(); }
    else if (!e.shiftKey && document.activeElement === last) { e.preventDefault(); first.focus(); }
  });

  document.querySelectorAll(".try").forEach(function (b) {
    b.addEventListener("click", function () {
      open(b.getAttribute("data-src"), b.getAttribute("data-name"));
    });
  });

  document.getElementById("trial-close").addEventListener("click", close);

  document.addEventListener("keydown", function (e) {
    if (e.key === "Escape" && !trial.hidden) close();
  });

  frame.addEventListener("load", function () {
    if (frame.src && frame.src.indexOf("about:blank") === -1) loadEl.hidden = true;
  });

  var first = document.getElementById("try-first");
  if (first) {
    first.addEventListener("click", function () {
      open("https://somvv3a.github.io/masroofy/", "مصاريفي");
    });
  }
})();
