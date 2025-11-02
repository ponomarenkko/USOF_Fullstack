export async function fetchWithAuth(url, options = {}) {
  /* NO_STORE_CACHE */
  // Read token
  let token = null;
  try {
    const raw = localStorage.getItem('usof_user');
    token = raw ? JSON.parse(raw)?.token : null;
  } catch {}

  const method = (options.method || 'GET').toUpperCase();
  /* APPEND_TOKEN_QUERY */
  const headers = new Headers(options.headers || {});
  if (!headers.has('Cache-Control')) headers.set('Cache-Control', 'no-cache');
  if (!headers.has('Pragma')) headers.set('Pragma', 'no-cache');

  // Header token (for routes that use tokenToBody)
  if (token && !headers.has('token') && !headers.has('Authorization')) {
    headers.set('token', token);
  }

  let finalUrl = url;

  if (method === 'GET' || method === 'HEAD') {
    // Some GET routes expect token via query - add if missing
    if (token) {
      try {
        const u = new URL(url, window.location.origin);
        if (!u.searchParams.get('token')) {
          u.searchParams.set('token', token);
        }
        finalUrl = u.toString();
      } catch {
        finalUrl = url + (url.includes('?') ? '&' : '?') + 'token=' + encodeURIComponent(token);
      }
    }
  } else {
    // For non-GET methods, inject token into JSON body when it's JSON;
    // if FormData provided, append token there.
    const ct = headers.get('Content-Type') || headers.get('content-type');
    const isJson = !ct || ct.includes('application/json');
    if (isJson && !(options.body instanceof FormData)) {
      let obj = {};
      if (options.body) {
        try { obj = typeof options.body === 'string' ? JSON.parse(options.body) : options.body; } catch { obj = {}; }
      }
      if (token && !obj.token) obj.token = token;
      options.body = JSON.stringify(obj);
      if (!ct) headers.set('Content-Type', 'application/json');
    } else if (options.body instanceof FormData) {
      if (token && !options.body.has('token')) options.body.append('token', token);
    }
  }

  
  // Build finalUrl and include token in query for GET to satisfy back-end expecting query.token
  finalUrl = url;
  try {
    if (method === 'GET' && token) {
      const u = new URL(finalUrl, window.location.origin);
      if (!u.searchParams.has('token')) {
        u.searchParams.set('token', token);
        finalUrl = u.toString();
      }
    } else {
      finalUrl = url;
    }
  } catch (_) {
    // Fallback without URL constructor
    if (method === 'GET' && token && finalUrl.indexOf('token=') === -1) {
      finalUrl += (finalUrl.indexOf('?') === -1 ? '?' : '&') + 'token=' + encodeURIComponent(token);
    }
  }
return fetch(finalUrl, { ...options, headers, cache: 'no-store' })
    .then((res) => {
      /* HANDLE_304_OK */
      if (res && res.status === 304) {
        const blob = new Blob([JSON.stringify({})], { type: 'application/json' });
        return new Response(blob, { status: 200, statusText: 'OK', headers: res.headers });
      }
      return res;
    });
}
