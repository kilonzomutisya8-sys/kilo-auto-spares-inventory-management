// Lets the app install as an icon on the computer or phone, open fast, and open when the internet is down.
// It tries the internet first, so uploading a new index.html to GitHub updates the app.
const CACHE = "kilo-v2", TOOLS = "kilo-tools-v1";
self.addEventListener("install", () => self.skipWaiting());
self.addEventListener("activate", e => e.waitUntil((async () => {
  for (const k of await caches.keys()) if (k.startsWith("kilo-v") && k !== CACHE) await caches.delete(k);
  await self.clients.claim();
})()));
self.addEventListener("fetch", e => {
  if (e.request.method !== "GET") return;
  const url = new URL(e.request.url);
  // The page: newest version, or the saved one if the internet takes over 4 seconds
  if (e.request.mode === "navigate") {
    const net = fetch(e.request).then(async r => { if (r.ok) await (await caches.open(CACHE)).put(e.request, r.clone()); return r; });
    e.waitUntil(net.catch(() => {}));
    e.respondWith((async () => {
      const saved = await caches.match(e.request, { ignoreSearch: true });
      if (!saved) return net;
      return Promise.race([net.catch(() => saved), new Promise(ok => setTimeout(() => ok(saved), 4000))]);
    })());
    return;
  }
  // Tools with a fixed version never change, so they are downloaded once
  if (url.hostname === "cdn.jsdelivr.net" || url.hostname === "cdnjs.cloudflare.com") {
    e.respondWith((async () => {
      const box = await caches.open(TOOLS), hit = await box.match(e.request);
      if (hit) return hit;
      const r = await fetch(e.request);
      if (r.ok) await box.put(e.request, r.clone());
      return r;
    })());
  }
});
