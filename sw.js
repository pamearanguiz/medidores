const CACHE = 'medidores360-v2';
const ASSETS = ['./index.html', './manifest.json'];
self.addEventListener('install', e => { e.waitUntil(caches.open(CACHE).then(c => c.addAll(ASSETS))); self.skipWaiting(); });
self.addEventListener('activate', e => { e.waitUntil(caches.keys().then(keys => Promise.all(keys.filter(k=>k!==CACHE).map(k=>caches.delete(k))))); self.clients.claim(); });
self.addEventListener('fetch', e => { e.respondWith(caches.match(e.request).then(cached => { if(cached) return cached; return fetch(e.request).then(res => { if(res&&res.status===200&&e.request.method==='GET'){const cl=res.clone();caches.open(CACHE).then(c=>c.put(e.request,cl));} return res; }).catch(()=>cached); })); });
self.addEventListener('sync', e => { if(e.tag==='sync-lecturas') e.waitUntil(self.clients.matchAll().then(cs=>cs.forEach(c=>c.postMessage({type:'DO_SYNC'})))); });
