import { configureStore, combineReducers } from '@reduxjs/toolkit';
import storage from 'redux-persist/lib/storage';
import { persistReducer, persistStore } from 'redux-persist';
import userReducer from './slices/userSlice';
import searchParametersReducer from './slices/searchParametersSlice';

const rootReducer = combineReducers({
  user: userReducer,
  searchParameters: searchParametersReducer
});

const persistConfig = {
  key: 'root',
  storage,
  whitelist: ['user', 'searchParameters']
};

const persistedReducer = persistReducer(persistConfig, rootReducer);

export const store = configureStore({
  reducer: persistedReducer,
  middleware: (getDefaultMiddleware) =>
    getDefaultMiddleware({
      serializableCheck: false
    })
});

export const persistor = persistStore(store);
