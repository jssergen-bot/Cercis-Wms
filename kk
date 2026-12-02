<!doctype html><html><head><meta charset=utf8><meta name=viewport content="width=device-width,initial-scale=1,viewport-fit=cover"><style>:root{color-scheme:light;box-sizing:border-box;padding-top:env(safe-area-inset-top,0px);padding-bottom:env(safe-area-inset-bottom,0px)}html{scroll-padding-top:env(safe-area-inset-top,0px)}body{margin:0;padding:0;font:14px -apple-system,BlinkMacSystemFont,sans-serif;background:#fff;color:#000}img{max-width:100%}[hidden]:not([hidden=until-found i]){display:none!important}</style></head><body>
<title>Cercis WMS</title>
<meta name="claude:viewport-fit-sides" content="cover">
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&family=Space+Grotesk:wght@500;600;700&family=IBM+Plex+Mono:wght@400;500&display=swap">
<style>
/* Düzen: üstte başlık ve eylemler, altında özet satırı, sonra sekmeli çalışma alanı. Tek sütun; tablolar kendi içinde yatay kayar. */
:root {
  --bg: #F2F4F8;
  --surface: #FFFFFF;
  --ink: #152033;
  --muted: #5A6678;
  --line: #DCE1EA;
  --accent: #2A4A9C;
  --accent-ink: #FFFFFF;
  --accent-soft: #E6ECFA;
  --warn: #8A5200;
  --warn-soft: #FFF0D6;
  --bad: #A32D2D;
  --bad-soft: #FBE4E4;
  --ok: #1E6B45;
  --ok-soft: #DDF3E7;
  --font-display: 'Space Grotesk', system-ui, sans-serif;
  --font-body: 'Inter', system-ui, -apple-system, 'Segoe UI', sans-serif;
  --font-mono: 'IBM Plex Mono', ui-monospace, Menlo, Consolas, monospace;
}
@media (prefers-color-scheme: dark) {
  :root:not([data-theme="light"]) {
    --bg: #0E141E; --surface: #16202F; --ink: #E7ECF4; --muted: #9AA6B8; --line: #2A364A;
    --accent: #8AABF5; --accent-ink: #0E141E; --accent-soft: #1F2D4A;
    --warn: #F0B35C; --warn-soft: #3A2E16; --bad: #F29A9A; --bad-soft: #3F1F1F; --ok: #7ED3A5; --ok-soft: #173326;
    color-scheme: dark;
  }
}
:root[data-theme="dark"] {
  --bg: #0E141E; --surface: #16202F; --ink: #E7ECF4; --muted: #9AA6B8; --line: #2A364A;
  --accent: #8AABF5; --accent-ink: #0E141E; --accent-soft: #1F2D4A;
  --warn: #F0B35C; --warn-soft: #3A2E16; --bad: #F29A9A; --bad-soft: #3F1F1F; --ok: #7ED3A5; --ok-soft: #173326;
  color-scheme: dark;
}
* { box-sizing: border-box; }
body { background: var(--bg); color: var(--ink); font-family: var(--font-body); font-size: 14px; line-height: 1.5; }
.wrap {
  max-width: 1120px; margin: 0 auto; padding-block: 24px 48px;
  padding-left: max(16px, env(safe-area-inset-left, 0px));
  padding-right: max(16px, env(safe-area-inset-right, 0px));
  display: flex; flex-direction: column; gap: 18px;
}
h1, h2, h3 { font-family: var(--font-display); margin: 0; text-wrap: balance; }
h1 { font-size: 28px; font-weight: 700; letter-spacing: -0.01em; line-height: 1.15; }
h2 { font-size: 17px; font-weight: 600; }
p { margin: 0; }
.sub { color: var(--muted); margin-top: 4px; }
.brand { display: flex; flex-direction: column; align-items: flex-start; gap: 6px; min-width: 0; }
.brand .logo { display: block; width: 168px; max-width: 100%; height: auto; border-radius: 6px; border: 1px solid var(--line); background: #000; }
.brand h1 { font-size: 15px; font-weight: 600; letter-spacing: 0.42em; line-height: 1; padding-left: 2px; }
.brand .sub { margin-top: 0; }
.top { display: flex; flex-wrap: wrap; gap: 14px 20px; align-items: flex-end; justify-content: space-between; }
.actions { display: flex; flex-wrap: wrap; gap: 8px; align-items: center; }
.status { font-size: 12px; color: var(--muted); min-height: 1em; }
.status.bad { color: var(--bad); }
.btn {
  font: inherit; font-weight: 500; font-size: 13px; padding: 8px 14px; border-radius: 6px; cursor: pointer;
  border: 1px solid var(--line); background: var(--surface); color: var(--ink);
}
.btn:hover:not(:disabled) { border-color: var(--accent); }
.btn:disabled { opacity: 0.5; cursor: not-allowed; }
.btn.primary { background: var(--accent); border-color: var(--accent); color: var(--accent-ink); }
.btn.danger { color: var(--bad); }
.btn.small { padding: 4px 10px; font-size: 12px; }
.btn.armed { background: var(--bad); border-color: var(--bad); color: var(--surface); }
:focus-visible { outline: 2px solid var(--accent); outline-offset: 2px; }
.note { padding: 10px 14px; border-radius: 6px; display: flex; flex-wrap: wrap; gap: 8px 14px; align-items: center; background: var(--accent-soft); }
.note.warn { background: var(--warn-soft); color: var(--warn); }
.note.bad { background: var(--bad-soft); color: var(--bad); }
.note .grow { flex: 1 1 260px; min-width: 0; }
.stats { display: flex; flex-wrap: wrap; gap: 10px 34px; padding: 14px 0; border-block: 1px solid var(--line); }
.stat { display: flex; flex-direction: column; gap: 2px; min-width: 0; }
.stat .lbl { font-size: 11px; letter-spacing: 0.06em; text-transform: uppercase; color: var(--muted); }
.stat .val { font-family: var(--font-display); font-size: 24px; font-weight: 600; font-variant-numeric: tabular-nums; line-height: 1.2; }
.stat .val small { font-size: 13px; font-weight: 500; color: var(--muted); margin-left: 3px; }
.stat.warn .val { color: var(--warn); }
.stat .lbl.last { text-transform: none; letter-spacing: 0; font-size: 12px; }
.tabs { display: flex; gap: 4px; border-bottom: 1px solid var(--line); overflow-x: auto; }
.tab { font: inherit; font-weight: 500; background: none; border: 0; border-bottom: 2px solid transparent; padding: 10px 14px; color: var(--muted); cursor: pointer; white-space: nowrap; margin-bottom: -1px; }
.tab[aria-selected="true"] { color: var(--accent); border-bottom-color: var(--accent); }
.panel { display: flex; flex-direction: column; gap: 14px; min-width: 0; }
.toolbar { display: flex; flex-wrap: wrap; gap: 8px; align-items: center; }
.toolbar .search { flex: 1 1 240px; min-width: 0; }
input, select { font: inherit; color: var(--ink); background: var(--surface); border: 1px solid var(--line); border-radius: 6px; padding: 8px 10px; min-width: 0; }
input:focus, select:focus { border-color: var(--accent); }
.count { color: var(--muted); font-size: 12px; }
.tablewrap { overflow-x: auto; background: var(--surface); border: 1px solid var(--line); border-radius: 8px; }
table { border-collapse: collapse; width: 100%; min-width: 620px; }
th, td { text-align: left; padding: 9px 12px; border-bottom: 1px solid var(--line); vertical-align: middle; }
tbody tr:last-child td { border-bottom: 0; }
tbody tr:hover { background: var(--accent-soft); }
th { font-size: 11px; letter-spacing: 0.06em; text-transform: uppercase; color: var(--muted); font-weight: 600; white-space: nowrap; }
th button { font: inherit; letter-spacing: inherit; text-transform: inherit; color: inherit; font-weight: inherit; background: none; border: 0; padding: 0; cursor: pointer; }
th button[data-active="true"] { color: var(--accent); }
td.num, th.num { text-align: right; font-variant-numeric: tabular-nums; }
.mono { font-family: var(--font-mono); font-size: 13px; }
.pill { display: inline-block; font-size: 11px; padding: 1px 8px; border-radius: 99px; background: var(--warn-soft); color: var(--warn); font-weight: 500; }
.empty { padding: 28px 16px; text-align: center; color: var(--muted); }
.editor { background: var(--surface); border: 1px solid var(--accent); border-radius: 8px; padding: 16px; display: flex; flex-direction: column; gap: 14px; }
.editor[hidden] { display: none; }
.fields { display: grid; grid-template-columns: repeat(auto-fit, minmax(170px, 1fr)); gap: 12px; }
.field { display: flex; flex-direction: column; gap: 4px; min-width: 0; }
.field label { font-size: 12px; color: var(--muted); }
.row-actions { display: flex; flex-wrap: wrap; gap: 8px; }
.row-actions .spacer { flex: 1; }
details.group { background: var(--surface); border: 1px solid var(--line); border-radius: 8px; }
details.group > summary { list-style: none; cursor: pointer; padding: 11px 14px; display: flex; flex-wrap: wrap; gap: 4px 14px; align-items: baseline; }
details.group > summary::-webkit-details-marker { display: none; }
details.group > summary::before { content: "▸"; color: var(--muted); width: 12px; }
details.group[open] > summary::before { content: "▾"; }
details.group .gname { font-family: var(--font-display); font-weight: 600; font-size: 15px; }
details.group .gmeta { color: var(--muted); font-variant-numeric: tabular-nums; }
details.group .gbody { padding: 0 6px 8px; overflow-x: auto; }
details.group .gbody table { min-width: 440px; }
.groups { display: flex; flex-direction: column; gap: 8px; }
.drop {
  display: flex; flex-direction: column; gap: 6px; align-items: center; text-align: center; cursor: pointer;
  padding: 28px 16px; border: 1.5px dashed var(--line); border-radius: 8px; background: var(--surface);
}
.drop.over, .drop:hover { border-color: var(--accent); background: var(--accent-soft); }
.drop strong { font-family: var(--font-display); font-size: 16px; }
.drop input { position: absolute; width: 1px; height: 1px; opacity: 0; }
.cols { display: flex; flex-wrap: wrap; gap: 6px; }
.cols code { font-family: var(--font-mono); font-size: 12px; background: var(--accent-soft); color: var(--accent); padding: 2px 8px; border-radius: 4px; }
.box { background: var(--surface); border: 1px solid var(--line); border-radius: 8px; padding: 16px; display: flex; flex-direction: column; gap: 12px; }
.counts { display: flex; flex-wrap: wrap; gap: 8px 26px; }
.counts .c { display: flex; flex-direction: column; }
.counts .c b { font-family: var(--font-display); font-size: 22px; font-variant-numeric: tabular-nums; }
.counts .c span { font-size: 12px; color: var(--muted); }
.radios { display: flex; flex-direction: column; gap: 6px; }
.radios label { display: flex; gap: 8px; align-items: flex-start; cursor: pointer; }
.radios input { margin-top: 3px; padding: 0; }
.changes { margin: 0; padding: 0; list-style: none; display: flex; flex-direction: column; gap: 4px; font-size: 13px; }
.changes li { display: flex; flex-wrap: wrap; gap: 2px 10px; }
.muted { color: var(--muted); }
.warn-text { color: var(--warn); }
@media (prefers-reduced-motion: no-preference) {
  .btn, .tab, .drop { transition: background-color 0.15s, border-color 0.15s, color 0.15s; }
}
</style>

<div class="wrap">
  <header class="top">
    <div class="brand">
      <img class="logo" src="data:image/png;base64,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" alt="Cercis" width="640" height="136">
      <h1>WMS</h1>
      <p class="sub">Kumaş rulolarının barkod, renk, metre ve lokasyon kayıtları</p>
    </div>
    <div class="actions">
      <span id="saveStatus" class="status" role="status" aria-live="polite"></span>
      <button class="btn" id="btnInstall" type="button" hidden>Masaüstü uygulaması kur</button>
      <button class="btn" id="btnAdd" type="button">Rulo ekle</button>
      <button class="btn" id="btnExport" type="button" hidden>Excel'e aktar</button>
      <button class="btn primary" id="btnGoImport" type="button">Excel yükle</button>
    </div>
  </header>

  <div id="banner"></div>
  <section class="stats" id="stats" aria-label="Özet"></section>

  <form class="editor" id="editor" hidden autocomplete="off">
    <h2 id="editorTitle">Rulo ekle</h2>
    <div class="fields" id="fields">
      <div class="field"><label for="e-k">Kumaş</label><input id="e-k" list="dl-k" required></div>
      <div class="field"><label for="e-b">Barkod</label><input id="e-b" class="mono" required></div>
      <div class="field"><label for="e-r">Renk adı</label><input id="e-r"></div>
      <div class="field"><label for="e-m">Metre</label><input id="e-m" inputmode="decimal" required></div>
      <div class="field"><label for="e-l">Lokasyon</label><input id="e-l" list="dl-l"></div>
    </div>
    <datalist id="dl-k"></datalist>
    <datalist id="dl-l"></datalist>
    <p id="editorErr" class="warn-text" role="alert" hidden></p>
    <div class="row-actions">
      <button class="btn primary" type="submit">Kaydet</button>
      <button class="btn" type="button" id="editorCancel">Vazgeç</button>
      <span class="spacer"></span>
      <button class="btn danger" type="button" id="editorDelete" hidden>Rulo sil</button>
    </div>
  </form>

  <nav class="tabs" role="tablist" aria-label="Görünümler">
    <button class="tab" role="tab" id="t-stok" data-tab="stok" aria-selected="true">Stok</button>
    <button class="tab" role="tab" id="t-lok" data-tab="lok" aria-selected="false">Lokasyonlar</button>
    <button class="tab" role="tab" id="t-kumas" data-tab="kumas" aria-selected="false">Kumaşlar</button>
    <button class="tab" role="tab" id="t-excel" data-tab="excel" aria-selected="false">Excel ile eşitle</button>
  </nav>

  <section class="panel" id="p-stok" role="tabpanel" aria-labelledby="t-stok">
    <div class="toolbar">
      <input class="search" id="q" type="search" placeholder="Barkod okut veya ara: kumaş, renk, lokasyon" aria-label="Ara">
      <select id="fk" aria-label="Kumaşa göre süz"></select>
      <select id="fl" aria-label="Lokasyona göre süz"></select>
    </div>
    <p class="count" id="resCount"></p>
    <div class="tablewrap">
      <table>
        <thead id="stokHead"></thead>
        <tbody id="stokBody"></tbody>
      </table>
    </div>
    <div id="more"></div>
  </section>

  <section class="panel" id="p-lok" role="tabpanel" aria-labelledby="t-lok" hidden>
    <div class="groups" id="lokList"></div>
  </section>

  <section class="panel" id="p-kumas" role="tabpanel" aria-labelledby="t-kumas" hidden>
    <div class="groups" id="kumasList"></div>
  </section>

  <section class="panel" id="p-excel" role="tabpanel" aria-labelledby="t-excel" hidden>
    <div class="box">
      <h2>Excel dosyasından güncelle</h2>
      <p class="muted">Excel'de yaptığın değişiklikleri kaydedip dosyayı buraya yükle. Uygulama barkoda bakarak yeni rulo ekler, değişenleri günceller ve istersen dosyada olmayanları siler. Dosyanın ilk satırında şu başlıklar olmalı:</p>
      <div class="cols"><code>Kumaş</code><code>Barkod</code><code>Renk Adı</code><code>Metre</code><code>Lokasyon</code></div>
      <p class="muted">Başlıklar farklı yazılmışsa (Mt, Raf, Renk gibi) uygulama çoğunu tanır. Sütun sırası önemli değil. Bu beşinin dışında eklediğin her yeni sütun da uygulamada otomatik olarak yeni bir sütun olur.</p>
      <div class="row-actions"><button class="btn" id="btnTemplate" type="button" hidden>Boş şablonu indir</button></div>
    </div>
    <label class="drop" id="drop" for="file">
      <strong>Excel dosyasını seç veya buraya bırak</strong>
      <span class="muted">.xlsx, .xls veya .csv</span>
      <input type="file" id="file" accept=".xlsx,.xls,.csv">
    </label>
    <div id="importResult"></div>
  </section>
</div>

<script src="https://cdnjs.cloudflare.com/ajax/libs/xlsx/0.18.5/xlsx.full.min.js"></script>
<script type="application/json" id="claude-artifacts-manifest">{"permissions": []}</script>
<script>
(function () {
  'use strict';

  var $ = function (id) { return document.getElementById(id); };
  var nf = new Intl.NumberFormat('tr-TR', { maximumFractionDigits: 2 });
  var fm = function (n) { return nf.format(n || 0); };
  var PAGE = 200;
  var CHUNK = 400;
  var LS_KEY = 'kumas-depo-v1';

  var state = {
    rows: [], cols: [], meta: null, sample: false, loading: true, loadSlow: false,
    storage: 'db', cleared: false, hasData: false, nChunks: 0,
    tab: 'stok', q: '', fk: '', fl: '', sort: { k: 'k', d: 1 }, limit: PAGE, editing: null
  };
  var dbh = null, dl = null;
  var saveBusy = false, saveAgain = false;
  var hayCache = new WeakMap();

  /* ---------- yardımcılar ---------- */
  function h(tag, attrs) {
    var e = document.createElement(tag);
    if (attrs) {
      Object.keys(attrs).forEach(function (k) {
        var v = attrs[k];
        if (v == null || v === false) return;
        if (k === 'class') e.className = v;
        else if (k === 'text') e.textContent = v;
        else if (k.indexOf('on') === 0) e.addEventListener(k.slice(2), v);
        else e.setAttribute(k, v === true ? '' : v);
      });
    }
    for (var i = 2; i < arguments.length; i++) {
      var kids = [].concat(arguments[i]);
      for (var j = 0; j < kids.length; j++) {
        var c = kids[j];
        if (c == null || c === false) continue;
        e.append(c.nodeType ? c : document.createTextNode(String(c)));
      }
    }
    return e;
  }
  function norm(s) {
    return String(s == null ? '' : s).toLocaleLowerCase('tr')
      .replace(/ı/g, 'i').replace(/ş/g, 's').replace(/ğ/g, 'g')
      .replace(/ü/g, 'u').replace(/ö/g, 'o').replace(/ç/g, 'c')
      .replace(/[^a-z0-9]/g, '');
  }
  function toNum(v) {
    if (typeof v === 'number') return isFinite(v) ? Math.round(v * 100) / 100 : NaN;
    var s = String(v == null ? '' : v).trim().replace(/\s/g, '');
    if (!s) return 0;
    if (s.indexOf(',') >= 0 && s.indexOf('.') >= 0) {
      if (s.lastIndexOf(',') > s.lastIndexOf('.')) s = s.replace(/\./g, '').replace(',', '.');
      else s = s.replace(/,/g, '');
    } else if (s.indexOf(',') >= 0) s = s.replace(',', '.');
    var n = parseFloat(s);
    return isFinite(n) ? Math.round(n * 100) / 100 : NaN;
  }
  function fmtDate(iso) {
    try {
      return new Date(iso).toLocaleString('tr-TR', { day: 'numeric', month: 'short', year: 'numeric', hour: '2-digit', minute: '2-digit' });
    } catch (e) { return ''; }
  }
  function getv(r, k) { return k.indexOf('x:') === 0 ? (r.x && r.x[k.slice(2)] != null ? r.x[k.slice(2)] : '') : r[k]; }
  function cmp(a, b) { return String(a || '').localeCompare(String(b || ''), 'tr', { numeric: true }); }
  function uniq(arr) { return Array.from(new Set(arr)); }
  async function cap(name) {
    try {
      var c = window.claude;
      if (!c || !c.use) return null;
      return (await c.use(name)) || null;
    } catch (e) { return null; }
  }
  function setSave(text, bad) {
    var el = $('saveStatus');
    el.textContent = text || '';
    el.className = 'status' + (bad ? ' bad' : '');
  }

  /* ---------- örnek veri ---------- */
  function sampleRows() {
    var fabrics = ['Pamuklu Poplin', 'Viskon Krep', 'Keten Görünümlü', 'Saten', 'Polar Fleece', 'Denim 10 oz'];
    var colors = ['Lacivert', 'Ekru', 'Bordo', 'Haki', 'Antrasit', 'Hardal', 'Kırık Beyaz'];
    var locs = ['A-01-1', 'A-01-2', 'A-02-1', 'B-01-1', 'B-02-3', 'C-01-2'];
    var out = [];
    for (var i = 0; i < 30; i++) {
      out.push({
        k: fabrics[i % 6], r: colors[(i * 3 + 1) % 7],
        b: String(8690001000 + i * 37), m: Math.round((20 + ((i * 53) % 90) + (i % 4) * 0.5) * 10) / 10,
        l: i === 11 ? '' : locs[(i * 5) % 6]
      });
    }
    return out;
  }

  /* ---------- kayıt ---------- */
  async function persist() {
    if (saveBusy) { saveAgain = true; return; }
    saveBusy = true;
    setSave('Kaydediliyor…');
    try {
      do { saveAgain = false; await writeAll(); } while (saveAgain);
      setSave('Kaydedildi ' + new Date().toLocaleTimeString('tr-TR', { hour: '2-digit', minute: '2-digit' }));
    } catch (e) {
      var why = (e && (e.message || e.code)) || 'bilinmeyen hata';
      if (e && e.code === 'quota_exceeded') why = 'veritabanı dolu';
      setSave('Kaydedilemedi: ' + why, true);
    } finally { saveBusy = false; }
  }
  async function writeAll() {
    var rows = state.rows.slice();
    var meta = Object.assign({}, state.meta || {}, { updatedAt: new Date().toISOString(), count: rows.length, cols: state.cols.slice() });
    if (state.storage === 'db' && dbh) {
      var v = Date.now();
      var chunks = [], cur = [], size = 0;
      rows.forEach(function (r) {
        var len = JSON.stringify(r).length;
        if (cur.length && (cur.length >= CHUNK || size + len > 150000)) { chunks.push(cur); cur = []; size = 0; }
        cur.push(r); size += len;
      });
      if (cur.length) chunks.push(cur);
      var n = chunks.length;
      var col = dbh.collection('stok');
      for (var i = 0; i < n; i++) {
        await col.doc('c' + String(i).padStart(3, '0')).set({ v: v, rows: chunks[i] });
      }
      meta.v = v; meta.n = n;
      await col.doc('meta').set(meta);
      for (var j = n; j < state.nChunks; j++) await col.doc('c' + String(j).padStart(3, '0')).delete();
      state.nChunks = n;
      state.meta = meta;
    } else {
      state.meta = meta;
      try { localStorage.setItem(LS_KEY, JSON.stringify({ rows: rows, meta: meta })); }
      catch (e) { throw { message: 'tarayıcı depolaması kullanılamıyor' }; }
    }
  }
  function commit(rows, cols) {
    state.rows = rows;
    if (cols) state.cols = cols;
    state.sample = false;
    state.cleared = true;
    state.hasData = true;
    state.meta = Object.assign({}, state.meta || {});
    renderAll();
    persist();
  }

  /* ---------- görünümler ---------- */
  function renderBanner() {
    var b = $('banner');
    b.replaceChildren();
    if (state.loading) {
      b.append(h('div', { class: 'note' }, h('span', { class: 'grow', text: state.loadSlow ? 'Veriler henüz alınamadı. Bağlantı gelince otomatik yüklenecek.' : 'Veriler yükleniyor…' })));
      return;
    }
    if (state.sample) {
      b.append(h('div', { class: 'note warn' },
        h('span', { class: 'grow', text: 'Örnek veri gösteriliyor. Kendi Excel dosyanı yüklediğinde bunların yerini alır.' + (state.dbPending ? ' Kayıtlı veriler hâlâ aranıyor, bulunursa otomatik yüklenecek.' : '') }),
        h('button', { class: 'btn small', type: 'button', onclick: function () { state.rows = []; state.sample = false; state.cleared = true; renderAll(); } }, 'Örneği temizle')
      ));
      return;
    }
    if (state.storage !== 'db') {
      b.append(h('div', { class: 'note warn' }, h('span', { class: 'grow', text: 'Bu görünümde ortak veritabanı kullanılamıyor. Veriler yalnızca bu tarayıcıda saklanıyor.' })));
    }
  }
  function renderStats() {
    var s = $('stats');
    s.replaceChildren();
    var rows = state.rows;
    var meters = rows.reduce(function (a, r) { return a + (r.m || 0); }, 0);
    var locs = uniq(rows.filter(function (r) { return r.l; }).map(function (r) { return r.l; })).length;
    var noLoc = rows.filter(function (r) { return !r.l; }).length;
    function stat(lbl, val, unit, cls) {
      return h('div', { class: 'stat' + (cls ? ' ' + cls : '') }, h('span', { class: 'lbl', text: lbl }), h('span', { class: 'val' }, val, unit ? h('small', { text: unit }) : null));
    }
    s.append(stat('Rulo', fm(rows.length)), stat('Toplam metre', fm(meters), 'm'),
      stat('Kumaş çeşidi', fm(uniq(rows.map(function (r) { return r.k; })).length)), stat('Lokasyon', fm(locs)));
    if (noLoc) s.append(stat('Lokasyonsuz rulo', fm(noLoc), '', 'warn'));
    var last = state.meta && state.meta.last;
    var info = last
      ? 'Son Excel: ' + last.name + ', ' + fmtDate(last.at) + ' (' + last.added + ' yeni, ' + last.changed + ' değişen' + (last.removed ? ', ' + last.removed + ' silinen' : '') + ')'
      : (state.meta && state.meta.updatedAt ? 'Son güncelleme: ' + fmtDate(state.meta.updatedAt) : '');
    if (info) s.append(h('div', { class: 'stat' }, h('span', { class: 'lbl last', text: info })));
  }
  function renderFilters() {
    var fk = $('fk'), fl = $('fl');
    var ks = uniq(state.rows.map(function (r) { return r.k; }).filter(Boolean)).sort(cmp);
    var ls = uniq(state.rows.map(function (r) { return r.l; }).filter(Boolean)).sort(cmp);
    if (state.fk && ks.indexOf(state.fk) < 0) state.fk = '';
    if (state.fl && state.fl !== '__none' && ls.indexOf(state.fl) < 0) state.fl = '';
    fk.replaceChildren(h('option', { value: '', text: 'Tüm kumaşlar' }));
    ks.forEach(function (k) { fk.append(h('option', { value: k, text: k })); });
    fk.value = state.fk;
    fl.replaceChildren(h('option', { value: '', text: 'Tüm lokasyonlar' }), h('option', { value: '__none', text: 'Lokasyonsuz' }));
    ls.forEach(function (l) { fl.append(h('option', { value: l, text: l })); });
    fl.value = state.fl;
    $('dl-k').replaceChildren.apply($('dl-k'), ks.map(function (k) { return h('option', { value: k }); }));
    $('dl-l').replaceChildren.apply($('dl-l'), ls.map(function (l) { return h('option', { value: l }); }));
  }
  function hay(r) {
    var x = hayCache.get(r);
    if (x == null) { x = norm(r.b + ' ' + r.k + ' ' + r.r + ' ' + r.l + ' ' + (r.x ? Object.keys(r.x).map(function (c) { return r.x[c]; }).join(' ') : '')); hayCache.set(r, x); }
    return x;
  }
  function filtered() {
    var toks = state.q.trim().split(/\s+/).map(norm).filter(Boolean);
    return state.rows.filter(function (r) {
      if (state.fk && r.k !== state.fk) return false;
      if (state.fl === '__none') { if (r.l) return false; }
      else if (state.fl && r.l !== state.fl) return false;
      var hh = hay(r);
      return toks.every(function (t) { return hh.indexOf(t) >= 0; });
    });
  }
  var COLS = [['k', 'Kumaş'], ['b', 'Barkod'], ['r', 'Renk'], ['m', 'Metre'], ['l', 'Lokasyon']];
  function renderStok() {
    var head = $('stokHead');
    var tr = h('tr');
    COLS.concat(state.cols.map(function (c) { return ['x:' + c, c]; })).forEach(function (c) {
      var active = state.sort.k === c[0];
      var arrow = active ? (state.sort.d === 1 ? ' ↑' : ' ↓') : '';
      tr.append(h('th', { class: c[0] === 'm' ? 'num' : '', 'aria-sort': active ? (state.sort.d === 1 ? 'ascending' : 'descending') : 'none' },
        h('button', { type: 'button', 'data-active': active ? 'true' : 'false', onclick: function () {
          if (state.sort.k === c[0]) state.sort.d = -state.sort.d; else state.sort = { k: c[0], d: 1 };
          renderStok();
        } }, c[1] + arrow)));
    });
    tr.append(h('th', { 'aria-label': 'İşlem' }));
    head.replaceChildren(tr);

    var list = filtered();
    var k = state.sort.k, d = state.sort.d;
    list.sort(function (a, b) {
      var c = k === 'm' ? (a.m - b.m) : cmp(getv(a, k), getv(b, k));
      if (c === 0) c = cmp(a.b, b.b);
      return c * d;
    });
    var total = list.reduce(function (a, r) { return a + (r.m || 0); }, 0);
    $('resCount').textContent = fm(list.length) + ' rulo · ' + fm(total) + ' m' + (list.length !== state.rows.length ? ' (toplam ' + fm(state.rows.length) + ' rulodan)' : '');

    var body = $('stokBody');
    body.replaceChildren();
    if (!list.length) {
      body.append(h('tr', null, h('td', { colspan: 6 + state.cols.length, class: 'empty', text: state.rows.length ? 'Aramaya uyan rulo yok.' : 'Henüz rulo yok. Excel dosyası yükle veya "Rulo ekle" ile ilk kaydı gir.' })));
    }
    list.slice(0, state.limit).forEach(function (r) {
      body.append(h('tr', null,
        h('td', { text: r.k }),
        h('td', { class: 'mono', text: r.b }),
        h('td', { text: r.r }),
        h('td', { class: 'num', text: fm(r.m) }),
        h('td', null, r.l ? r.l : h('span', { class: 'pill', text: 'Lokasyonsuz' })),
        state.cols.map(function (c) { return h('td', { text: r.x && r.x[c] != null ? String(r.x[c]) : '' }); }),
        h('td', { class: 'num' }, h('button', { class: 'btn small', type: 'button', disabled: state.sample, onclick: function () { openEditor(r); } }, 'Düzenle'))
      ));
    });
    var more = $('more');
    more.replaceChildren();
    if (list.length > state.limit) {
      more.append(h('button', { class: 'btn', type: 'button', onclick: function () { state.limit += PAGE; renderStok(); } }, 'Daha fazla göster (' + fm(list.length - state.limit) + ' rulo daha)'));
    }
  }
  function miniTable(headers, rows) {
    var t = h('table', null, h('thead', null, h('tr', null, headers.map(function (x, i) {
      return h('th', { class: x[1] ? 'num' : '', text: x[0] });
    }))));
    var tb = h('tbody');
    rows.forEach(function (r) { tb.append(h('tr', null, r)); });
    t.append(tb);
    return t;
  }
  function renderGroups(host, keyFn, order, build, emptyText) {
    host.replaceChildren();
    var map = new Map();
    state.rows.forEach(function (r) {
      var key = keyFn(r);
      if (!map.has(key)) map.set(key, []);
      map.get(key).push(r);
    });
    if (!map.size) { host.append(h('div', { class: 'empty', text: emptyText })); return; }
    Array.from(map.keys()).sort(order).forEach(function (key) {
      var rows = map.get(key);
      var meters = rows.reduce(function (a, r) { return a + (r.m || 0); }, 0);
      var built = false;
      var body = h('div', { class: 'gbody' });
      var det = h('details', { class: 'group' },
        h('summary', null, h('span', { class: 'gname', text: key }), h('span', { class: 'gmeta', text: fm(rows.length) + ' rulo · ' + fm(meters) + ' m' })),
        body);
      det.addEventListener('toggle', function () {
        if (det.open && !built) { built = true; body.append(build(rows)); }
      });
      host.append(det);
    });
  }
  function renderLok() {
    renderGroups($('lokList'), function (r) { return r.l || 'Lokasyonsuz'; },
      function (a, b) { if (a === 'Lokasyonsuz') return -1; if (b === 'Lokasyonsuz') return 1; return cmp(a, b); },
      function (rows) {
        return miniTable([['Kumaş'], ['Renk'], ['Barkod'], ['Metre', true]],
          rows.slice().sort(function (a, b) { return cmp(a.k, b.k) || cmp(a.r, b.r); }).map(function (r) {
            return [h('td', { text: r.k }), h('td', { text: r.r }), h('td', { class: 'mono', text: r.b }), h('td', { class: 'num', text: fm(r.m) })];
          }));
      }, 'Henüz kayıtlı rulo yok.');
  }
  function renderKumas() {
    renderGroups($('kumasList'), function (r) { return r.k || 'Adsız kumaş'; }, cmp,
      function (rows) {
        var byColor = new Map();
        rows.forEach(function (r) {
          var key = r.r || '(renk yok)';
          if (!byColor.has(key)) byColor.set(key, []);
          byColor.get(key).push(r);
        });
        return miniTable([['Renk'], ['Rulo', true], ['Metre', true], ['Lokasyonlar']],
          Array.from(byColor.keys()).sort(cmp).map(function (c) {
            var rs = byColor.get(c);
            var ls = uniq(rs.map(function (r) { return r.l || 'lokasyonsuz'; })).sort(cmp);
            return [h('td', { text: c }), h('td', { class: 'num', text: fm(rs.length) }),
              h('td', { class: 'num', text: fm(rs.reduce(function (a, r) { return a + (r.m || 0); }, 0)) }),
              h('td', { text: ls.slice(0, 8).join(', ') + (ls.length > 8 ? ' +' + (ls.length - 8) : '') })];
          }));
      }, 'Henüz kayıtlı rulo yok.');
  }
  function renderAll() {
    renderBanner();
    renderStats();
    renderFilters();
    $('btnAdd').disabled = state.loading || state.sample;
    if (state.tab === 'stok') renderStok();
    else if (state.tab === 'lok') renderLok();
    else if (state.tab === 'kumas') renderKumas();
  }
  function setTab(t) {
    state.tab = t;
    ['stok', 'lok', 'kumas', 'excel'].forEach(function (n) {
      $('p-' + n).hidden = n !== t;
      $('t-' + (n === 'lok' ? 'lok' : n)).setAttribute('aria-selected', n === t ? 'true' : 'false');
    });
    renderAll();
  }

  /* ---------- rulo ekle / düzenle ---------- */
  var delArmed = false;
  function openEditor(row) {
    state.editing = row ? { isNew: false, b: row.b } : { isNew: true, b: '' };
    delArmed = false;
    $('editorTitle').textContent = row ? 'Rulo düzenle' : 'Rulo ekle';
    $('e-k').value = row ? row.k : '';
    $('e-b').value = row ? row.b : '';
    $('e-b').readOnly = !!row;
    $('e-r').value = row ? row.r : '';
    $('e-m').value = row ? String(row.m).replace('.', ',') : '';
    $('e-l').value = row ? row.l : '';
    $('fields').querySelectorAll('.xf').forEach(function (nd) { nd.remove(); });
    state.cols.forEach(function (c, i) {
      var inp = h('input', { id: 'e-x-' + i, 'data-col': c });
      inp.value = row && row.x && row.x[c] != null ? String(row.x[c]) : '';
      $('fields').append(h('div', { class: 'field xf' }, h('label', { for: 'e-x-' + i, text: c }), inp));
    });
    $('editorErr').hidden = true;
    var del = $('editorDelete');
    del.hidden = !row;
    del.textContent = 'Rulo sil';
    del.classList.remove('armed');
    $('editor').hidden = false;
    $('editor').scrollIntoView({ block: 'nearest' });
    (row ? $('e-m') : $('e-b')).focus();
  }
  function closeEditor() { state.editing = null; $('editor').hidden = true; }
  function editorError(msg) { var e = $('editorErr'); e.textContent = msg; e.hidden = false; }
  $('editor').addEventListener('submit', function (ev) {
    ev.preventDefault();
    if (!state.editing) return;
    var b = $('e-b').value.trim();
    var k = $('e-k').value.trim();
    var m = toNum($('e-m').value);
    if (!b) return editorError('Barkod boş olamaz.');
    if (!k) return editorError('Kumaş adı boş olamaz.');
    if (isNaN(m) || m < 0) return editorError('Metre için sıfır veya daha büyük bir sayı gir.');
    var rec = { k: k, b: b, r: $('e-r').value.trim(), m: m, l: $('e-l').value.trim() };
    var orig = state.editing.isNew ? null : state.rows.filter(function (r) { return r.b === state.editing.b; })[0];
    var xo = {};
    $('fields').querySelectorAll('.xf input').forEach(function (inp) {
      var c = inp.getAttribute('data-col'), v = inp.value.trim();
      if (!v) return;
      xo[c] = (orig && orig.x && orig.x[c] != null && String(orig.x[c]) === v) ? orig.x[c] : v;
    });
    if (Object.keys(xo).length) rec.x = xo;
    var rows;
    if (state.editing.isNew) {
      if (state.rows.some(function (r) { return r.b === b; })) return editorError('Bu barkod zaten kayıtlı. Listeden bulup düzenle.');
      rows = state.rows.concat([rec]);
    } else {
      rows = state.rows.map(function (r) { return r.b === state.editing.b ? rec : r; });
    }
    closeEditor();
    commit(rows);
  });
  $('editorCancel').addEventListener('click', closeEditor);
  $('editorDelete').addEventListener('click', function () {
    var btn = $('editorDelete');
    if (!delArmed) { delArmed = true; btn.textContent = 'Silmek için tekrar bas'; btn.classList.add('armed'); return; }
    var b = state.editing && state.editing.b;
    closeEditor();
    commit(state.rows.filter(function (r) { return r.b !== b; }));
  });
  $('btnAdd').addEventListener('click', function () { if (state.tab !== 'stok') setTab('stok'); openEditor(null); });

  /* ---------- Excel içe aktarma ---------- */
  var SYN = {
    b: ['barkod', 'barkodno', 'barcode', 'rulobarkod', 'barkodnumarasi', 'rulono', 'topno'],
    k: ['kumas', 'kumasadi', 'kumasismi', 'kumascinsi', 'urun', 'urunadi', 'kalite', 'cins'],
    r: ['renk', 'renkadi', 'renkismi'],
    m: ['metre', 'mt', 'mtr', 'metraj', 'miktar', 'bakiye', 'stok', 'kalanmetre'],
    l: ['lokasyon', 'konum', 'raf', 'adres', 'depoadresi', 'rafadresi', 'yer']
  };
  var imp = { wb: null, name: '', sheet: '', res: null, mode: 'sync' };

  function parseSheet(ws) {
    var aoa = XLSX.utils.sheet_to_json(ws, { header: 1, raw: true, defval: '' });
    var map = null, hi = -1;
    for (var i = 0; i < Math.min(aoa.length, 15) && !map; i++) {
      var m = {};
      aoa[i].forEach(function (c, ci) {
        var n = norm(c);
        Object.keys(SYN).forEach(function (key) { if (!(key in m) && SYN[key].indexOf(n) >= 0) m[key] = ci; });
      });
      if ('b' in m && Object.keys(m).length >= 3) { map = m; hi = i; }
    }
    if (!map) {
      var first = (aoa[0] || []).filter(function (c) { return String(c).trim(); }).slice(0, 8).join(', ');
      return { error: 'Başlık satırı bulunamadı. En az Barkod sütunu ve diğer iki sütun gerekli. Dosyanın ilk satırında şunlar var: ' + (first || 'boş') };
    }
    var known = {};
    Object.keys(map).forEach(function (key) { known[map[key]] = true; });
    var extra = [], seen = {};
    (aoa[hi] || []).forEach(function (c, ci) {
      var name = String(c == null ? '' : c).trim();
      if (!name || known[ci]) return;
      var base = name, nn = 2;
      while (seen[name]) { name = base + ' (' + nn + ')'; nn++; }
      seen[name] = true;
      extra.push({ name: name, idx: ci });
    });
    var cut = Math.max(0, extra.length - 30);
    extra = extra.slice(0, 30);
    var r0 = 0, c0 = 0;
    try { var rg = XLSX.utils.decode_range(ws['!ref']); r0 = rg.s.r; c0 = rg.s.c; } catch (e) { /* başlangıç A1 sayılır */ }
    function extraVal(ri, ci, v) {
      try {
        var cellx = ws[XLSX.utils.encode_cell({ r: ri + r0, c: ci + c0 })];
        if (cellx && cellx.t === 'n' && cellx.z && XLSX.SSF.is_date(cellx.z)) {
          var d = XLSX.SSF.parse_date_code(cellx.v);
          var pd = function (q) { return String(q).padStart(2, '0'); };
          return pd(d.d) + '.' + pd(d.m) + '.' + d.y + ((d.H || d.M) ? ' ' + pd(d.H) + ':' + pd(d.M) : '');
        }
      } catch (e) { /* ham değer kalır */ }
      return v;
    }
    var out = new Map(), dupes = 0, skipped = 0, badMetre = 0;
    for (var r = hi + 1; r < aoa.length; r++) {
      var row = aoa[r];
      var bv = row[map.b];
      var b = typeof bv === 'number' ? (Number.isInteger(bv) ? bv.toFixed(0) : String(bv)) : String(bv == null ? '' : bv).trim();
      if (!b) { if (row.some(function (c) { return String(c).trim(); })) skipped++; continue; }
      var cell = function (key) { return key in map ? String(row[map[key]] == null ? '' : row[map[key]]).trim() : ''; };
      var m2 = 'm' in map ? toNum(row[map.m]) : 0;
      if (isNaN(m2)) { m2 = 0; badMetre++; }
      if (out.has(b)) dupes++;
      var rec = { k: cell('k'), b: b, r: cell('r'), m: m2, l: cell('l') };
      var xv = {};
      extra.forEach(function (e) {
        var v = row[e.idx];
        if (v == null) return;
        v = extraVal(r, e.idx, v);
        if (typeof v === 'string') v = v.trim();
        if (v === '') return;
        xv[e.name] = v;
      });
      if (Object.keys(xv).length) rec.x = xv;
      out.set(b, rec);
    }
    var missing = ['k', 'r', 'm', 'l'].filter(function (x) { return !(x in map); });
    return { rows: out, dupes: dupes, skipped: skipped, badMetre: badMetre, missing: missing, cols: extra.map(function (e) { return e.name; }), cut: cut };
  }
  function xs(r, c) { return r.x && r.x[c] != null ? String(r.x[c]) : ''; }
  function plan(p) {
    var old = new Map();
    if (!state.sample) state.rows.forEach(function (r) { old.set(r.b, r); });
    var oldCols = state.sample ? [] : state.cols;
    var added = [], changed = [], same = 0;
    p.rows.forEach(function (n, b) {
      var o = old.get(b);
      if (!o) added.push(n);
      else if (o.k !== n.k || o.r !== n.r || o.m !== n.m || o.l !== n.l || p.cols.some(function (c) { return xs(o, c) !== xs(n, c); })) changed.push({ o: o, n: n });
      else same++;
    });
    var removed = Array.from(old.values()).filter(function (o) { return !p.rows.has(o.b); });
    var merged = new Map(old);
    p.rows.forEach(function (n, b) {
      var o = old.get(b);
      if (!o) { merged.set(b, n); return; }
      var x = Object.assign({}, o.x);
      p.cols.forEach(function (c) { if (n.x && n.x[c] != null) x[c] = n.x[c]; else delete x[c]; });
      var rec = { k: n.k, b: n.b, r: n.r, m: n.m, l: n.l };
      if (Object.keys(x).length) rec.x = x;
      merged.set(b, rec);
    });
    p.added = added; p.changed = changed; p.same = same; p.removed = removed;
    p.newCols = p.cols.filter(function (c) { return oldCols.indexOf(c) < 0; });
    p.droppedCols = oldCols.filter(function (c) { return p.cols.indexOf(c) < 0; });
    p.mergeCols = oldCols.concat(p.newCols);
    p.syncRows = Array.from(p.rows.values());
    p.mergeRows = Array.from(merged.values());
    return p;
  }
  function describe(o, n, cols) {
    var parts = [];
    if (o.m !== n.m) parts.push('Metre ' + fm(o.m) + ' → ' + fm(n.m));
    if (o.l !== n.l) parts.push('Lokasyon ' + (o.l || '—') + ' → ' + (n.l || '—'));
    if (o.k !== n.k) parts.push('Kumaş ' + (o.k || '—') + ' → ' + (n.k || '—'));
    if (o.r !== n.r) parts.push('Renk ' + (o.r || '—') + ' → ' + (n.r || '—'));
    (cols || []).forEach(function (c) {
      if (xs(o, c) !== xs(n, c)) parts.push(c + ' ' + (xs(o, c) || '—') + ' → ' + (xs(n, c) || '—'));
    });
    return parts.join(' · ');
  }
  function analyze() {
    var ws = imp.wb.Sheets[imp.sheet];
    var p = parseSheet(ws);
    imp.res = p.error ? p : plan(p);
    renderImport();
  }
  function renderImport() {
    var host = $('importResult');
    host.replaceChildren();
    var p = imp.res;
    if (!p) return;
    if (p.error) { host.append(h('div', { class: 'note bad' }, h('span', { class: 'grow', text: p.error }))); return; }
    var box = h('div', { class: 'box' });
    box.append(h('h2', { text: imp.name }));
    if (imp.wb.SheetNames.length > 1) {
      var sel = h('select', { 'aria-label': 'Sayfa seç', onchange: function () { imp.sheet = sel.value; analyze(); } },
        imp.wb.SheetNames.map(function (n) { return h('option', { value: n, text: 'Sayfa: ' + n }); }));
      sel.value = imp.sheet;
      box.append(sel);
    }
    box.append(h('div', { class: 'counts' },
      cnt(p.added.length, 'yeni rulo'), cnt(p.changed.length, 'değişen'), cnt(p.same, 'aynı kalan'),
      cnt(p.removed.length, 'dosyada olmayan')));
    var warns = [];
    if (p.missing.length) warns.push('Dosyada şu sütunlar yok: ' + p.missing.map(function (x) { return { k: 'Kumaş', r: 'Renk', m: 'Metre', l: 'Lokasyon' }[x]; }).join(', ') + '. Bu alanlar boş kalır.');
    if (p.dupes) warns.push(p.dupes + ' satırda barkod tekrar ediyor; son satır geçerli sayıldı.');
    if (p.skipped) warns.push(p.skipped + ' satır barkodu olmadığı için atlandı.');
    if (p.badMetre) warns.push(p.badMetre + ' satırda metre okunamadı, 0 yazıldı.');
    if (p.cut) warns.push('En fazla 30 ek sütun alınır, ' + p.cut + ' sütun atlandı.');
    warns.forEach(function (w) { box.append(h('p', { class: 'warn-text', text: w })); });
    if (p.cols.length) box.append(h('p', { class: 'muted', text: 'Ek sütunlar: ' + p.cols.join(', ') + (p.newCols.length ? ' (yeni: ' + p.newCols.join(', ') + ')' : '') }));
    if (p.droppedCols.length) box.append(h('p', { class: 'warn-text', text: 'Uygulamada olup dosyada olmayan sütunlar: ' + p.droppedCols.join(', ') + (imp.mode === 'sync' ? ' (birebir eşitlemede kaldırılır)' : ' (olduğu gibi kalır)') }));
    if (p.changed.length) {
      box.append(h('h3', { text: 'Değişenler' }));
      box.append(h('ul', { class: 'changes' }, p.changed.slice(0, 8).map(function (c) {
        return h('li', null, h('span', { class: 'mono', text: c.n.b }), h('span', { class: 'muted', text: describe(c.o, c.n, p.cols) }));
      })));
      if (p.changed.length > 8) box.append(h('p', { class: 'muted', text: '… ve ' + (p.changed.length - 8) + ' değişiklik daha' }));
    }
    var radios = h('div', { class: 'radios', role: 'radiogroup', 'aria-label': 'Eşitleme biçimi' },
      radio('sync', 'Excel ile birebir eşitle', 'Dosyada olmayan rulolar uygulamadan da silinir. Excel dosyan ana kayıt ise bunu seç.'),
      radio('merge', 'Sadece ekle ve güncelle', 'Dosyada olmayan rulolar uygulamada kalır.'));
    box.append(radios);
    var removeNote = imp.mode === 'sync' && p.removed.length;
    var apply = h('button', { class: 'btn primary', type: 'button', onclick: applyImport }, removeNote ? 'Uygula, ' + p.removed.length + ' rulo silinecek' : 'Uygula');
    box.append(h('div', { class: 'row-actions' }, apply, h('button', { class: 'btn', type: 'button', onclick: function () { imp.res = null; imp.wb = null; $('file').value = ''; renderImport(); } }, 'Vazgeç')));
    host.append(box);
    function cnt(n, l) { return h('div', { class: 'c' }, h('b', { text: fm(n) }), h('span', { text: l })); }
    function radio(val, title, sub) {
      var inp = h('input', { type: 'radio', name: 'mode', value: val, onchange: function () { imp.mode = val; renderImport(); } });
      inp.checked = imp.mode === val;
      return h('label', null, inp, h('span', null, h('strong', { text: title }), h('br'), h('span', { class: 'muted', text: sub })));
    }
  }
  function applyImport() {
    var p = imp.res;
    if (!p || p.error) return;
    var rows = imp.mode === 'sync' ? p.syncRows : p.mergeRows;
    var cols = imp.mode === 'sync' ? p.cols : p.mergeCols;
    state.meta = Object.assign({}, state.meta || {}, {
      last: { name: imp.name, at: new Date().toISOString(), added: p.added.length, changed: p.changed.length, removed: imp.mode === 'sync' ? p.removed.length : 0, mode: imp.mode }
    });
    imp.res = null; imp.wb = null; $('file').value = '';
    $('importResult').replaceChildren();
    state.fk = ''; state.fl = ''; state.q = ''; $('q').value = '';
    commit(rows, cols);
    setTab('stok');
  }
  function handleFile(file) {
    if (!file) return;
    if (!window.XLSX) { imp.res = { error: 'Excel okuyucu yüklenemedi. Sayfayı yenileyip tekrar dene.' }; renderImport(); return; }
    var rd = new FileReader();
    rd.onload = function () {
      try {
        var bytes = new Uint8Array(rd.result);
        if (/\.csv$/i.test(file.name)) {
          var txt;
          try { txt = new TextDecoder('utf-8', { fatal: true }).decode(bytes); }
          catch (e) { txt = new TextDecoder('windows-1254').decode(bytes); }
          var line = txt.split(/\r?\n/)[0] || '';
          var fs = (line.split(';').length > line.split(',').length) ? ';' : (line.split('\t').length > line.split(',').length ? '\t' : ',');
          imp.wb = XLSX.read(txt, { type: 'string', raw: true, FS: fs });
        } else {
          imp.wb = XLSX.read(bytes, { type: 'array' });
        }
        imp.name = file.name;
        imp.sheet = imp.wb.SheetNames[0];
        analyze();
      } catch (e) {
        imp.res = { error: 'Dosya okunamadı. .xlsx, .xls veya .csv dosyası seç.' };
        renderImport();
      }
    };
    rd.readAsArrayBuffer(file);
  }
  $('file').addEventListener('change', function (e) { handleFile(e.target.files[0]); });
  var drop = $('drop');
  ['dragenter', 'dragover'].forEach(function (n) { drop.addEventListener(n, function (e) { e.preventDefault(); drop.classList.add('over'); }); });
  ['dragleave', 'drop'].forEach(function (n) { drop.addEventListener(n, function (e) { e.preventDefault(); drop.classList.remove('over'); }); });
  drop.addEventListener('drop', function (e) { handleFile(e.dataTransfer && e.dataTransfer.files[0]); });
  $('btnGoImport').addEventListener('click', function () { setTab('excel'); });

  /* ---------- Excel'e aktar ---------- */
  function buildWorkbook(rows, cols) {
    cols = cols || [];
    var aoa = [['Kumaş', 'Barkod', 'Renk Adı', 'Metre', 'Lokasyon'].concat(cols)].concat(rows.map(function (r) {
      return [r.k, r.b, r.r, r.m, r.l].concat(cols.map(function (c) { return r.x && r.x[c] != null ? r.x[c] : ''; }));
    }));
    var ws = XLSX.utils.aoa_to_sheet(aoa);
    ws['!cols'] = [{ wch: 24 }, { wch: 16 }, { wch: 16 }, { wch: 10 }, { wch: 14 }].concat(cols.map(function () { return { wch: 16 }; }));
    var wb = XLSX.utils.book_new();
    XLSX.utils.book_append_sheet(wb, ws, 'Stok');
    return XLSX.write(wb, { type: 'array', bookType: 'xlsx' });
  }
  async function saveFile(filename, rows) {
    if (!dl || !window.XLSX) return;
    try {
      await dl.save({ filename: filename, data: buildWorkbook(rows, state.cols) });
      setSave('Dosya kaydedildi');
    } catch (e) {
      if (e && e.code === 'declined') return;
      setSave('Dosya kaydedilemedi', true);
    }
  }
  $('btnExport').addEventListener('click', function () { saveFile('kumas-depo-stok.xlsx', state.sample ? [] : state.rows); });
  $('btnTemplate').addEventListener('click', function () { saveFile('kumas-depo-sablon.xlsx', []); });

  /* ---------- arama ve sekmeler ---------- */
  $('q').addEventListener('input', function (e) { state.q = e.target.value; state.limit = PAGE; renderStok(); });
  $('fk').addEventListener('change', function (e) { state.fk = e.target.value; state.limit = PAGE; renderStok(); });
  $('fl').addEventListener('change', function (e) { state.fl = e.target.value; state.limit = PAGE; renderStok(); });
  document.querySelectorAll('.tab').forEach(function (t) { t.addEventListener('click', function () { setTab(t.dataset.tab); }); });

  /* ---------- başlangıç ---------- */
  function loadLocal() {
    try {
      var raw = localStorage.getItem(LS_KEY);
      if (raw) {
        var d = JSON.parse(raw);
        state.rows = d.rows || []; state.meta = d.meta || null; state.cols = (d.meta && d.meta.cols) || []; state.hasData = true;
        state.loading = false; renderAll(); return;
      }
    } catch (e) { /* depolama kullanılamıyor */ }
    state.rows = sampleRows(); state.sample = true; state.loading = false; renderAll();
  }
  async function init() {
    renderAll();
    cap('downloads').then(function (d) {
      dl = d;
      $('btnExport').hidden = !dl;
      $('btnTemplate').hidden = !dl;
    });
    var fallback = setTimeout(function () {
      if (!state.loading) return;
      if (!state.cleared) { state.rows = sampleRows(); state.sample = true; }
      state.loading = false; state.dbPending = true;
      renderAll();
    }, 4000);
    dbh = await cap('db');
    if (!dbh) { clearTimeout(fallback); state.dbPending = false; state.storage = 'local'; loadLocal(); return; }
    state.storage = 'db';
    var timer = setTimeout(function () { if (state.loading) { state.loadSlow = true; renderBanner(); } }, 10000);
    dbh.collection('stok').onSnapshot(function (snap) {
      if (saveBusy || saveAgain) return;
      clearTimeout(fallback);
      state.dbPending = false;
      var docs = snap.docs;
      var metaDoc = docs.find(function (d) { return d.id === 'meta'; });
      if (!metaDoc || !metaDoc.exists) {
        if (!snap.metadata.fromCache && !state.hasData) {
          clearTimeout(timer);
          if (!state.cleared) { state.rows = sampleRows(); state.sample = true; }
          state.loading = false; state.loadSlow = false; renderAll();
        }
        return;
      }
      var m = metaDoc.data();
      var chunks = docs.filter(function (d) { return /^c\d+$/.test(d.id); }).sort(function (a, b) { return a.id < b.id ? -1 : 1; });
      var ok = chunks.length >= m.n;
      var rows = [];
      for (var i = 0; ok && i < m.n; i++) {
        var cd = chunks[i].data();
        if (!cd || cd.v !== m.v) ok = false; else rows = rows.concat(cd.rows || []);
      }
      if (!ok) return;
      clearTimeout(timer);
      state.rows = rows; state.meta = m; state.nChunks = m.n; state.cols = m.cols || [];
      state.sample = false; state.hasData = true; state.loading = false; state.loadSlow = false;
      renderAll();
    }, function () {
      clearTimeout(timer);
      state.storage = 'local'; loadLocal();
    });
  }
  /* ---------- masaüstü uygulaması ---------- */
  async function drawIcon() {
    var c = document.createElement('canvas');
    c.width = 256; c.height = 256;
    var x = c.getContext('2d');
    x.fillStyle = '#000';
    if (x.roundRect) { x.beginPath(); x.roundRect(0, 0, 256, 256, 52); x.fill(); } else x.fillRect(0, 0, 256, 256);
    var img = document.querySelector('.brand .logo');
    try { await img.decode(); } catch (e) { /* çizilemezse yalnızca yazı kalır */ }
    if (img && img.naturalWidth) {
      var w = 208, hh = Math.round(w * img.naturalHeight / img.naturalWidth);
      x.drawImage(img, 24, 70, w, hh);
    }
    x.fillStyle = '#fff';
    x.font = '600 46px system-ui, "Segoe UI", sans-serif';
    x.textAlign = 'center';
    if ('letterSpacing' in x) x.letterSpacing = '10px';
    x.fillText('WMS', 133, 190);
    return c.toDataURL('image/png');
  }
  async function initDesktop() {
    var desktop = await cap('desktop');
    if (!desktop) return;
    var btn = $('btnInstall');
    if (desktop.window && desktop.app) {
      try { desktop.app.dock.setIcon(await drawIcon()).catch(function () {}); } catch (e) { /* simge ayarlanamadı */ }
      try { await desktop.window.setOptions({ width: 1180, height: 780, minWidth: 760, minHeight: 520 }); } catch (e) { /* pencere ayarı sonra uygulanır */ }
      return;
    }
    function offer(st) {
      if (st === 'opened' || st === 'cancelled') return;
      var open = st === 'installed' && desktop.install.open;
      if (open || st === 'available') {
        btn.hidden = false;
        btn.textContent = open ? 'Uygulamayı aç' : 'Masaüstü uygulaması kur';
        btn.onclick = function () { desktop.install[open ? 'open' : 'request']().then(offer, function () {}); };
      } else btn.hidden = true;
    }
    offer(await desktop.install.state());
  }
  init();
  initDesktop();
})();
</script>

</body></html>
