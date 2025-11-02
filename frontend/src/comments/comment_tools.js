// frontend/src/comments/comment_tools.js
import { SERVER_URL } from '../const';
import { fetchWithAuth } from '../utils/fetchWithAuth';

/**
 * Hotfix: remove credentials:'include' to avoid
 * "Cannot use wildcard in Access-Control-Allow-Origin when credentials flag is true"
 * We still pass token in headers.
 */
export async function deleteComment(commentId, postId) {
  const rawToken =
    (typeof localStorage !== 'undefined' && (localStorage.getItem('token') || localStorage.getItem('accessToken'))) || '';

  const baseHeaders = {
    'Content-Type': 'application/json',
    ...(rawToken ? { Authorization: `Bearer ${rawToken}`, token: rawToken } : {})
  };

  const del = (url) =>
    fetchWithAuth(url, {
      method: 'DELETE',
      headers: baseHeaders
      // credentials removed to fix CORS with wildcard origin
    });

  let res = await del(`${SERVER_URL}/api/comments/${commentId}`);

  if (!res.ok && postId && [400, 404, 405].includes(res.status)) {
    res = await del(`${SERVER_URL}/api/posts/${postId}/comments/${commentId}`);
  }

  if (res.status === 401) {
    const detail = await safeDetail(res);
    const e = new Error(detail || 'Unauthorized');
    e.code = 'AUTH';
    throw e;
  }

  if (!res.ok) {
    const detail = await safeDetail(res);
    throw new Error(detail || `Delete failed (${res.status})`);
  }

  return true;
}

async function safeDetail(res) {
  try {
    const t = await res.text();
    try {
      const j = JSON.parse(t);
      return j?.message || t;
    } catch {
      return t;
    }
  } catch {
    return '';
  }
}
