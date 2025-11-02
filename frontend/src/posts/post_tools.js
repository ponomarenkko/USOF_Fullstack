import { SERVER_URL, LIKE, UPDATE, DELETE } from "../const";
import { fetchWithAuth } from '../utils/fetchWithAuth';

function deletePostById(postId, curUser, deleteUser, successFunc) {
    fetchWithAuth(SERVER_URL + `/api/posts/${postId}`, {
        method: 'DELETE',
        headers: {
            'Content-Type': 'application/json',
            'token': curUser.token
        }
    })
    .then((response) => {
        if (!response.ok) {
            throw response;
        } else {
            if (typeof successFunc === 'function') successFunc();
        }
    })
    .catch((err) => {
        console.log('err', err, err.body);
        switch(err.status) {
            case 401:
                if (typeof deleteUser === 'function') deleteUser();
                break;
            default:
                console.error('API error: redirect to /error suppressed');
        }
    });
}

function likeClick(type, action, curPost, curUser, setCurPost, onUnauthorized) {
    if (!curPost || !curPost.id || !curUser || !curUser.token) return;

    const endpoint = (type === LIKE) ? 'like' : 'dislike';
    const method = (action === UPDATE) ? 'POST' : 'DELETE';

    fetchWithAuth(SERVER_URL + `/api/posts/${curPost.id}/${endpoint}`, {
        method: method,
        headers: {
            'Content-Type': 'application/json',
            'token': curUser.token
        }
    })
    .then((response) => {
        if (!response.ok) throw response;
        return response.json().catch(() => ({}));
    })
    .then(() => {
        
        // Optimistic update
        setCurPost((prev) => {
            if (!prev) return prev;
            const next = { ...prev };
            const prevType = next.isLiked && next.isLiked.type ? next.isLiked.type : null;

            if (method === 'POST') {
                if (endpoint === 'like') {
                    if (prevType === 'dislike') next.dislikesCount = Math.max(0, (next.dislikesCount || 0) - 1);
                    if (prevType !== 'like') next.likesCount = (next.likesCount || 0) + 1;
                    next.isLiked = { type: 'like' };
                } else {
                    if (prevType === 'like') next.likesCount = Math.max(0, (next.likesCount || 0) - 1);
                    if (prevType !== 'dislike') next.dislikesCount = (next.dislikesCount || 0) + 1;
                    next.isLiked = { type: 'dislike' };
                }
            } else {
                if (prevType === 'like') next.likesCount = Math.max(0, (next.likesCount || 0) - 1);
                if (prevType === 'dislike') next.dislikesCount = Math.max(0, (next.dislikesCount || 0) - 1);
                next.isLiked = null;
            }
            return next;
        });
        // MARKS_CACHE: persist mark locally
        try {
            const raw = localStorage.getItem('usof_marks') || '{}';
            const cache = JSON.parse(raw);
            const p = cache[curPost.id] || {};
            // store last known values
            cache[curPost.id] = {
                isLiked: (typeof endpoint !== 'undefined' && method === 'POST') ? { type: endpoint } : null,
                likesCount: undefined,
                dislikesCount: undefined
            };
            localStorage.setItem('usof_marks', JSON.stringify(cache));
        } catch {}

    })
    .catch((err) => {
        console.log('err', err, err.body);
        // swallow 401 for like/dislike; do not log out user
    });
}

/* NO_OP_FAV */
function favClick(curPost, curUser, setCurPost, onUnauthorized) {
    // Backend favorite endpoints are not present; do optimistic local toggle.
    setCurPost((prev) => {
        if (!prev) return prev;
        const next = { ...prev };
        next.addToFavoritesUser = !prev.addToFavoritesUser;
        return next;
    });
}

export { deletePostById, likeClick, favClick };
