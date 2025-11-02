import { SERVER_URL } from "../const";
import { fetchWithAuth } from '../utils/fetchWithAuth';

function deleteCategoryById(categoryId, curUser, deleteUser, successFunc) {
    fetchWithAuth(SERVER_URL + `/api/categories/${categoryId}`, {
        method: 'DELETE',
        headers: {
            'Content-Type': 'application/json',
            'token': curUser.token
        }
    })
    .then((response) => {
        if (!response.ok) {
            throw response;
        }
        else {
            successFunc();
        }
    })
    .catch((err) => {
        console.log('err', err, err.body);
        switch(err.status) {
            case 401:
                // prevent auto-logout on passive requests
                break;
            default:
                console.error('API error: redirect to /error suppressed');
        }
    });
}

export { deleteCategoryById };
