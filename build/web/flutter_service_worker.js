'use strict';
const MANIFEST = 'flutter-app-manifest';
const TEMP = 'flutter-temp-cache';
const CACHE_NAME = 'flutter-app-cache';

const RESOURCES = {"favicon.png": "1a18ae0950e8c90eb3a2e93c53b2afcf",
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
"flutter_bootstrap.js": "fd72243f3421cba9a9e7e6994acdd2ad",
"assets/NOTICES": "5aa03c6faa23ab7a1b13cad6d250e066",
"assets/packages/font_awesome_flutter/lib/fonts/Font-Awesome-7-Free-Regular-400.otf": "46be639d952abe98effde36da35e7701",
"assets/packages/font_awesome_flutter/lib/fonts/Font-Awesome-7-Brands-Regular-400.otf": "6d5e2c87bd7d6cdb568d4bda3b83335d",
"assets/packages/font_awesome_flutter/lib/fonts/Font-Awesome-7-Free-Solid-900.otf": "48b92e8451309fdcb73d294f0f6e9830",
"assets/packages/cupertino_icons/assets/CupertinoIcons.ttf": "33b7d9392238c04c131b6ce224e13711",
"assets/FontManifest.json": "9bbb925748e2c13ea18523888fa27060",
"assets/shaders/stretch_effect.frag": "40d68efbbf360632f614c731219e95f0",
"assets/shaders/ink_sparkle.frag": "ecc85a2e95f5e9f53123dcaf8cb9b6ce",
"assets/fonts/MaterialIcons-Regular.otf": "c2ef6a7bf81a3b89f51295ef928cb596",
"assets/assets/fonts/BrandIcons.otf": "61b469b1f135a590eb41bab60c621109",
"assets/assets/fonts/Poppins-Regular.ttf": "093ee89be9ede30383f39a899c485a82",
"assets/assets/fonts/InstrumentSerif-Italic.ttf": "3e1d24645b0d51b07d1c2321fccd73f1",
"assets/assets/fonts/IBMPlexSansArabic-Medium.ttf": "8ec2dc1fde6b217025b23890422f1e70",
"assets/assets/fonts/InstrumentSerif-Regular.ttf": "5eb8d8adf79484cd53b159e4dcf719b5",
"assets/assets/fonts/IBMPlexSansArabic-Regular.ttf": "f36223390481fdcdd0f763436b39c63a",
"assets/assets/fonts/Inter-Regular.ttf": "37dcabff629c3690303739be2e0b3524",
"assets/assets/fonts/IBMPlexSansArabic-SemiBold.ttf": "ab61f0dde312b4f0b8b11ada99026373",
"assets/assets/images/rawa-reminders.jpg": "d81c3a864b5b2e8bd4a0f3580f4b2ab6",
"assets/assets/images/lab-home-visit.jpg": "fd5e1b4ce61e19ceeaa01fa5e5b2bfce",
"assets/assets/images/lab_customer_screen.png": "bc5fc3bcc83b018c6b5a4811380ff077",
"assets/assets/images/lab_customer_home.png": "b28a3a32dfd794e1d8c1c80ac854f892",
"assets/assets/images/book_home.png": "a119976ea0564fac6c6efeb6e3dc765f",
"assets/assets/images/dawen-audio.jpg": "18f1708291d90f0feee426db794bbf33",
"assets/assets/images/alef_home.png": "50f81d1095cded1a675cb5766a8b227d",
"assets/assets/images/stretchout_exercise.png": "f2fde9465ca97cee8b65ea581370eda4",
"assets/assets/images/audio_page.png": "765131b4437f69ce9b4bbb2d1113e34b",
"assets/assets/images/me.JPG": "7bf67d21063b99c6c1ead647d414c739",
"assets/assets/images/rawa-progress.jpg": "d017058e063ede24e31f184512c7f9e4",
"assets/assets/images/rawa-priorities.jpg": "552909a40dedbc116ed70fd9556810b1",
"assets/assets/images/book_detail.png": "3dc8eb24516cd21185e030a23724ebc3",
"assets/assets/images/dawen-home.jpg": "ff06defc59dcee6b6cfeef5fd459a1be",
"assets/assets/images/alef_controller.png": "a367dd8f7d4aa657bc861581a6f47e2b",
"assets/assets/images/stretchout_home.png": "11601e4c109d4ccd32489caf102a1f8a",
"assets/assets/images/me.jpeg": "962b0073197d5e6c727a6a0421fb2015",
"assets/assets/images/lab-book-test.jpg": "645f613e8a8e21f25e5ff0f40a4f3d25",
"assets/assets/images/alef_arabic.png": "ebccb8894304e1d33695ff57d266450d",
"assets/assets/images/lab_chemist_home.png": "f88a4cd1a9482a3e6384ee96042b9468",
"assets/assets/images/stretchout_categories.png": "dd97d7d6b90e1d4888e4aad8089c93a7",
"assets/assets/images/dawen-detail.jpg": "a5d09e72d134408c4b9c3a26ace4ec2a",
"assets/assets/images/stretchout_design.png": "f7e10ea3f464083e74912d7924d1ac62",
"assets/assets/images/sultan-home.jpg": "71463ad80cb8ffc53644d32812a7b4d4",
"assets/assets/images/me_portrait.jpg": "acc65b028d83289eeb932bab4328ffbf",
"assets/assets/pdf/Mariam_Elmogy_CV_v9.pdf": "eb31f944d79a05fd0543fd28652de123",
"assets/AssetManifest.bin": "4c1e7516b577eadf7d791f4c582c370a",
"assets/AssetManifest.bin.json": "72ee281de714c63adb5d478d97a29446",
"index.html": "59d2136dde818fa3227a30ebd5a14519",
"/": "59d2136dde818fa3227a30ebd5a14519",
"manifest.json": "d602c8552f417b2c28710fc7e07886a8",
"main.dart.js": "06de46ea297454ae2b9e98b46447805b",
"icons/Icon-192.png": "228d8d745eb5bf95aa9f1be9399365b0",
"icons/Icon-maskable-512.png": "98994e9e5067fda0922394164334a90e",
"icons/Icon-maskable-192.png": "228d8d745eb5bf95aa9f1be9399365b0",
"icons/Icon-512.png": "98994e9e5067fda0922394164334a90e",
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
