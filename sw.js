const CACHE = 'recipes-v1';
const API_PATTERN = /supabase\.co\/rest\/v1\/recipes/;

self.addEventListener('install', () => self.skipWaiting());
self.addEventListener('activate', e => e.waitUntil(self.clients.claim()));

self.addEventListener('fetch', event => {
  const url = event.request.url;

  // Cache-first for Supabase API calls (recipes don't change mid-cook)
  if (API_PATTERN.test(url)) {
    event.respondWith(
      caches.open(CACHE).then(cache =>
        cache.match(event.request).then(cached => {
          const network = fetch(event.request).then(res => {
            cache.put(event.request, res.clone());
            return res;
          });
          return cached || network;
        })
      )
    );
    return;
  }

  // Cache-first for the app shell (HTML, SW itself)
  if (url.includes('index.html') || url === self.location.origin + '/') {
    event.respondWith(
      caches.open(CACHE).then(cache =>
        fetch(event.request)
          .then(res => { cache.put(event.request, res.clone()); return res; })
          .catch(() => cache.match(event.request))
      )
    );
  }
});
