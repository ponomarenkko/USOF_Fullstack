import { createSlice } from '@reduxjs/toolkit';

const initialState = (() => {
  try {
    const raw = typeof localStorage !== 'undefined' ? localStorage.getItem('usof_user') : null;
    return raw ? JSON.parse(raw) : {
      id: null,
      login: null,
      email: null,
      fullName: null,
      profilePicture: null,
      role: null,
      status: null,
      rating: null,
      token: null
    };
  } catch {
    return {
      id: null,
      login: null,
      email: null,
      fullName: null,
      profilePicture: null,
      role: null,
      status: null,
      rating: null,
      token: null
    };
  }
})();

const userSlice = createSlice({
  name: 'user',
  initialState,
  reducers: {
    setUser(state, action) {
      return { ...state, ...action.payload };
    },
    clearUser() {
      return {
        id: null,
        login: null,
        email: null,
        fullName: null,
        profilePicture: null,
        role: null,
        status: null,
        rating: null,
        token: null
      };
    }
  }
});

export const { setUser, clearUser } = userSlice.actions;
export default userSlice.reducer;
