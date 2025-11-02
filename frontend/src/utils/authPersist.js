
import { store } from '../store/store';
import { setUser, clearUser } from '../store/slices/userSlice';

(function bootstrapAuth() {
  try {
    const raw = localStorage.getItem('usof_user');
    if (raw) {
      const parsed = JSON.parse(raw);
      if (parsed && typeof parsed === 'object' && parsed.token) {
        store.dispatch(setUser(parsed));
      } else {
        // (preserve) avoided clearing usof_user when token missing
      }
    }
  } catch (e) {
    console.warn('auth restore error', e);
  }
})();

let prevUser;
store.subscribe(() => {
  try {
    const state = store.getState().user;
    if (state !== prevUser) {
      prevUser = state;
      if (state && state.token) {
        if (state && state.token) {
    localStorage.setItem('usof_user', JSON.stringify(state));
  }
      } else {
        // (preserve) avoided clearing usof_user when token missing
      }
    }
  } catch (e) {
    console.warn('auth persist error', e);
  }
});
