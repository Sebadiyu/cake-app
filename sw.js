/* ============================================================
   Claudia Celaibe — Service Worker
   HTML: network-first (siempre trae la última versión; cae al
   cache solo si no hay red). Estáticos: cache-first con refresco.
   Supabase y CDNs externas NUNCA se cachean: van siempre a la red.
   ============================================================ */

const CACHE = "cc-shell-v2";
const SHELL = [
  "index.html",
  "pedidos.html",
  "gastos.html",
  "calculadora.html",
  "vitrina.html",
  "landing.html",
  "assets/css/styles.css",
  "assets/js/config.js",
  "manifest.json",
  "claudiaSticker.png",
  "assets/icons/icon-192.png",
  "assets/icons/icon-512.png"
];

self.addEventListener("install", (e) => {
  e.waitUntil(caches.open(CACHE).then((c) => c.addAll(SHELL)).catch(() => {}));
  self.skipWaiting();
});

self.addEventListener("activate", (e) => {
  e.waitUntil(
    caches.keys().then((keys) =>
      Promise.all(keys.filter((k) => k !== CACHE).map((k) => caches.delete(k)))
    )
  );
  self.clients.claim();
});

self.addEventListener("fetch", (e) => {
  const req = e.request;
  const url = new URL(req.url);
  // Otro origen (Supabase, CDN) → directo a la red, nunca cache.
  if (url.origin !== self.location.origin) return;
  if (req.method !== "GET") return;

  const isHTML =
    req.mode === "navigate" ||
    (req.headers.get("accept") || "").includes("text/html");

  if (isHTML) {
    // Network-first: la última versión siempre que haya red.
    e.respondWith(
      fetch(req)
        .then((res) => {
          const copy = res.clone();
          caches.open(CACHE).then((c) => c.put(req, copy));
          return res;
        })
        .catch(() =>
          caches.match(req).then((hit) => hit || caches.match("index.html"))
        )
    );
  } else {
    // Estáticos: cache-first y refresco en segundo plano.
    e.respondWith(
      caches.match(req).then(
        (hit) =>
          hit ||
          fetch(req).then((res) => {
            const copy = res.clone();
            caches.open(CACHE).then((c) => c.put(req, copy));
            return res;
          })
      )
    );
  }
});
