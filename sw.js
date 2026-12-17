/* ============================================================
   Claudia Celaibe — Service Worker
   TODO lo propio (HTML, CSS, JS, imágenes): network-first — siempre
   trae la última versión publicada; cae al cache solo si no hay red.
   Así los cambios de diseño se ven al instante al recargar.
   Supabase y CDNs externas NUNCA se cachean: van siempre a la red.
   ============================================================ */

const CACHE = "cc-shell-v3";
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
  "claudiaLogo.png",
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

  // Network-first para TODO lo propio: siempre la última versión
  // publicada; guarda copia y cae al cache solo si no hay red.
  e.respondWith(
    fetch(req)
      .then((res) => {
        const copy = res.clone();
        caches.open(CACHE).then((c) => c.put(req, copy));
        return res;
      })
      .catch(() =>
        caches.match(req).then(
          (hit) => hit || (isHTML ? caches.match("index.html") : undefined)
        )
      )
  );
});
