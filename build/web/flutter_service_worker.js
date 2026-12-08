'use strict';
const MANIFEST = 'flutter-app-manifest';
const TEMP = 'flutter-temp-cache';
const CACHE_NAME = 'flutter-app-cache';

const RESOURCES = {"favicon.png": "6472c0d1e4678439c0b651d082a1d760",
"canvaskit/chromium/canvaskit.js.symbols": "e2d09f0e434bc118bf67dae526737d07",
"canvaskit/chromium/canvaskit.js": "a80c765aaa8af8645c9fb1aae53f9abf",
"canvaskit/chromium/canvaskit.wasm": "a726e3f75a84fcdf495a15817c63a35d",
"canvaskit/skwasm_heavy.js.symbols": "0755b4fb399918388d71b59ad390b055",
"canvaskit/canvaskit.js.symbols": "a3c9f77715b642d0437d9c275caba91e",
"canvaskit/skwasm.js": "8060d46e9a4901ca9991edd3a26be4f0",
"canvaskit/skwasm.wasm": "7e5f3afdd3b0747a1fd4517cea239898",
"canvaskit/skwasm.js.symbols": "3a4aadf4e8141f284bd524976b1d6bdc",
"canvaskit/skwasm_heavy.wasm": "b0be7910760d205ea4e011458df6ee01",
"canvaskit/canvaskit.js": "8331fe38e66b3a898c4f37648aaf7ee2",
"canvaskit/skwasm_heavy.js": "740d43a6b8240ef9e23eed8c48840da4",
"canvaskit/canvaskit.wasm": "9b6a7830bf26959b200594729d73538e",
"version.json": "c6aa56b857d5b7f654ba30e4c936018b",
"flutter_bootstrap.js": "acab504f6064e885a841c681e2d9b0c7",
"assets/NOTICES": "5aa03c6faa23ab7a1b13cad6d250e066",
"assets/packages/font_awesome_flutter/lib/fonts/Font-Awesome-7-Free-Regular-400.otf": "b2703f18eee8303425a5342dba6958db",
"assets/packages/font_awesome_flutter/lib/fonts/Font-Awesome-7-Brands-Regular-400.otf": "53a029311b380e7a954560563ff79340",
"assets/packages/font_awesome_flutter/lib/fonts/Font-Awesome-7-Free-Solid-900.otf": "5b8d20acec3e57711717f61417c1be44",
"assets/packages/cupertino_icons/assets/CupertinoIcons.ttf": "33b7d9392238c04c131b6ce224e13711",
"assets/FontManifest.json": "3cc4e263e162ecf3e63ce84e15bb7d98",
"assets/shaders/stretch_effect.frag": "40d68efbbf360632f614c731219e95f0",
"assets/shaders/ink_sparkle.frag": "ecc85a2e95f5e9f53123dcaf8cb9b6ce",
"assets/fonts/MaterialIcons-Regular.otf": "c87300fc906e42b952e87ff555efae62",
"assets/assets/fonts/Poppins-Regular.ttf": "093ee89be9ede30383f39a899c485a82",
"assets/assets/fonts/IBMPlexSansArabic-Medium.ttf": "8ec2dc1fde6b217025b23890422f1e70",
"assets/assets/fonts/IBMPlexSansArabic-Regular.ttf": "f36223390481fdcdd0f763436b39c63a",
"assets/assets/fonts/Inter-Regular.ttf": "37dcabff629c3690303739be2e0b3524",
"assets/assets/fonts/IBMPlexSansArabic-SemiBold.ttf": "ab61f0dde312b4f0b8b11ada99026373",
"assets/assets/images/lab_customer_screen.png": "f88a4cd1a9482a3e6384ee96042b9468",
"assets/assets/images/lab_customer_home.png": "9d8aab1ee9a509815dbf794e1c058b9a",
"assets/assets/images/book_home.png": "a119976ea0564fac6c6efeb6e3dc765f",
"assets/assets/images/alef_home.png": "50f81d1095cded1a675cb5766a8b227d",
"assets/assets/images/stretchout_exercise.png": "f2fde9465ca97cee8b65ea581370eda4",
"assets/assets/images/audio_page.png": "765131b4437f69ce9b4bbb2d1113e34b",
"assets/assets/images/me.JPG": "7bf67d21063b99c6c1ead647d414c739",
"assets/assets/images/rawa-progress.jpg": "0cf4e2cf8750063a983bc1f7311af680",
"assets/assets/images/rawa-priorities.jpg": "abe6fc8702965ac770c283f26481a7b0",
"assets/assets/images/book_detail.png": "3dc8eb24516cd21185e030a23724ebc3",
"assets/assets/images/dawen-home.jpg": "87588c21588ff143fa43a615c0950b35",
"assets/assets/images/alef_controller.png": "a367dd8f7d4aa657bc861581a6f47e2b",
"assets/assets/images/stretchout_home.png": "11601e4c109d4ccd32489caf102a1f8a",
"assets/assets/images/alef_arabic.png": "ebccb8894304e1d33695ff57d266450d",
"assets/assets/images/lab_chemist_home.png": "f88a4cd1a9482a3e6384ee96042b9468",
"assets/assets/images/stretchout_categories.png": "dd97d7d6b90e1d4888e4aad8089c93a7",
"assets/assets/images/dawen-detail.jpg": "8eea503597d3ce0cf2ea987a7cc0221e",
"assets/assets/images/stretchout_design.png": "f7e10ea3f464083e74912d7924d1ac62",
"assets/assets/images/sultan-home.jpg": "71463ad80cb8ffc53644d32812a7b4d4",
"assets/assets/pdf/Mariam_Elmogy_CV_v9.pdf": "eb31f944d79a05fd0543fd28652de123",
"assets/AssetManifest.bin": "c3462508927fb78db2fcd4de24aaeda9",
"assets/AssetManifest.bin.json": "595aef2ada3b92441ea641a489a565fd",
"index.html": "02d1bd141d58eb5ff7fae8fe246c1931",
"/": "02d1bd141d58eb5ff7fae8fe246c1931",
"manifest.json": "7cd7e1e4eacbc9c3c8d23bb5738352cd",
"main.dart.js": "37369453afc48ed9c1b8e7549b2328be",
"icons/Icon-192.png": "7621bc5634351aae869eeab106a13b90",
"icons/Icon-maskable-512.png": "b43072649c75ba8d67026b816e6880a2",
"icons/Icon-maskable-192.png": "0fac80acdbab93b4ad72cc2bf3e4804b",
"icons/Icon-512.png": "abe6bda5b43e7f538d196da4d1c4f1e3",
"flutter.js": "24bc71911b75b5f8135c949e27a2984e"};
// The application shell files that are downloaded before a service worker can
// start.
const CORE = ["main.dart.js",
"index.html",
"flutter_bootstrap.js",
"assets/AssetManifest.bin.json",
"assets/FontManifest.json"];

// During install, the TEMP cache is populated with the application shell files.
self.addEventListener("install", (event) => {
  self.skipWaiting();
  return event.waitUntil(
    caches.open(TEMP).then((cache) => {
      return cache.addAll(
        CORE.map((value) => new Request(value, {'cache': 'reload'})));
    })
  );
});
// During activate, the cache is populated with the temp files downloaded in
// install. If this service worker is upgrading from one with a saved
// MANIFEST, then use this to retain unchanged resource files.
self.addEventListener("activate", function(event) {
  return event.waitUntil(async function() {
    try {
      var contentCache = await caches.open(CACHE_NAME);
      var tempCache = await caches.open(TEMP);
      var manifestCache = await caches.open(MANIFEST);
      var manifest = await manifestCache.match('manifest');
      // When there is no prior manifest, clear the entire cache.
      if (!manifest) {
        await caches.delete(CACHE_NAME);
        contentCache = await caches.open(CACHE_NAME);
        for (var request of await tempCache.keys()) {
          var response = await tempCache.match(request);
          await contentCache.put(request, response);
        }
        await caches.delete(TEMP);
        // Save the manifest to make future upgrades efficient.
        await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
        // Claim client to enable caching on first launch
        self.clients.claim();
        return;
      }
      var oldManifest = await manifest.json();
      var origin = self.location.origin;
      for (var request of await contentCache.keys()) {
        var key = request.url.substring(origin.length + 1);
        if (key == "") {
          key = "/";
        }
        // If a resource from the old manifest is not in the new cache, or if
        // the MD5 sum has changed, delete it. Otherwise the resource is left
        // in the cache and can be reused by the new service worker.
        if (!RESOURCES[key] || RESOURCES[key] != oldManifest[key]) {
          await contentCache.delete(request);
        }
      }
      // Populate the cache with the app shell TEMP files, potentially overwriting
      // cache files preserved above.
      for (var request of await tempCache.keys()) {
        var response = await tempCache.match(request);
        await contentCache.put(request, response);
      }
      await caches.delete(TEMP);
      // Save the manifest to make future upgrades efficient.
      await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
      // Claim client to enable caching on first launch
      self.clients.claim();
      return;
    } catch (err) {
      // On an unhandled exception the state of the cache cannot be guaranteed.
      console.error('Failed to upgrade service worker: ' + err);
      await caches.delete(CACHE_NAME);
      await caches.delete(TEMP);
      await caches.delete(MANIFEST);
    }
  }());
});
// The fetch handler redirects requests for RESOURCE files to the service
// worker cache.
self.addEventListener("fetch", (event) => {
  if (event.request.method !== 'GET') {
    return;
  }
  var origin = self.location.origin;
  var key = event.request.url.substring(origin.length + 1);
  // Redirect URLs to the index.html
  if (key.indexOf('?v=') != -1) {
    key = key.split('?v=')[0];
  }
  if (event.request.url == origin || event.request.url.startsWith(origin + '/#') || key == '') {
    key = '/';
  }
  // If the URL is not the RESOURCE list then return to signal that the
  // browser should take over.
  if (!RESOURCES[key]) {
    return;
  }
  // If the URL is the index.html, perform an online-first request.
  if (key == '/') {
    return onlineFirst(event);
  }
  event.respondWith(caches.open(CACHE_NAME)
    .then((cache) =>  {
      return cache.match(event.request).then((response) => {
        // Either respond with the cached resource, or perform a fetch and
        // lazily populate the cache only if the resource was successfully fetched.
        return response || fetch(event.request).then((response) => {
          if (response && Boolean(response.ok)) {
            cache.put(event.request, response.clone());
          }
          return response;
        });
      })
    })
  );
});
self.addEventListener('message', (event) => {
  // SkipWaiting can be used to immediately activate a waiting service worker.
  // This will also require a page refresh triggered by the main worker.
  if (event.data === 'skipWaiting') {
    self.skipWaiting();
    return;
  }
  if (event.data === 'downloadOffline') {
    downloadOffline();
    return;
  }
});
// Download offline will check the RESOURCES for all files not in the cache
// and populate them.
async function downloadOffline() {
  var resources = [];
  var contentCache = await caches.open(CACHE_NAME);
  var currentContent = {};
  for (var request of await contentCache.keys()) {
    var key = request.url.substring(origin.length + 1);
    if (key == "") {
      key = "/";
    }
    currentContent[key] = true;
  }
  for (var resourceKey of Object.keys(RESOURCES)) {
    if (!currentContent[resourceKey]) {
      resources.push(resourceKey);
    }
  }
  return contentCache.addAll(resources);
}
// Attempt to download the resource online before falling back to
// the offline cache.
function onlineFirst(event) {
  return event.respondWith(
    fetch(event.request).then((response) => {
      return caches.open(CACHE_NAME).then((cache) => {
        cache.put(event.request, response.clone());
        return response;
      });
    }).catch((error) => {
      return caches.open(CACHE_NAME).then((cache) => {
        return cache.match(event.request).then((response) => {
          if (response != null) {
            return response;
          }
          throw error;
        });
      });
    })
  );
}
