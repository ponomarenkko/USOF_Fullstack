import { SERVER_URL } from "../const";
import { fetchWithAuth } from "./fetchWithAuth";

export async function resolveAuthorByUserId(userId, token) {
  if (!userId) return null;
  const headers = token ? { 'Authorization': 'Bearer ' + token } : {};
  // Try /api/users/:id
  try {
    const res = await fetchWithAuth(SERVER_URL + `/api/users/token`, { method: 'GET', headers });
    if (res && res.user) return res.user;
    if (res && res.login) return res; // sometimes controller may return plain user
  } catch {}
  // Fallback: /api/users?id=
  try {
    const res = await fetchWithAuth(SERVER_URL + `/api/users/id/${userId}`, { method: 'GET', headers });
    if (res && res.user) return res.user;
    if (res && res.login) return res;
  } catch {}
  return null;
}
