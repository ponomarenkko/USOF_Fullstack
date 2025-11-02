import { SERVER_URL } from "../const";
import { fetchWithAuth } from "../utils/fetchWithAuth";

/**
 * Удалить пользователя по id.
 * onUnauthorized — колбэк при 401/403 (например, сделать logout/redirect)
 * onSuccess — колбэк после успешного удаления
 * onError — колбэк при ошибке
 */
export function deleteUserById(userId, curUser, onUnauthorized, onSuccess, onError) {
  return fetchWithAuth(SERVER_URL + `/api/users/${userId}`, {
    method: 'DELETE',
    headers: { 'Content-Type': 'application/json' }
  })
  .then((res) => {
    if (res.status === 401 || res.status === 403) {
      if (typeof onUnauthorized === 'function') onUnauthorized();
      throw new Error('unauthorized');
    }
    if (!res.ok) {
      throw new Error(`delete failed with status ${res.status}`);
    }
    return res.json().catch(() => ({}));
  })
  .then(() => {
    try {
      window.dispatchEvent(new CustomEvent('user-deleted', { detail: { userId } }));
    } catch (_) {}
    if (typeof onSuccess === 'function') onSuccess();
  })
  .catch((err) => {
    if (typeof onError === 'function') onError(err);
    throw err;
  });
}