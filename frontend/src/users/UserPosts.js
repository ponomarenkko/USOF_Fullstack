import React, { useState, useEffect } from 'react';
import { useSelector, useDispatch } from 'react-redux';
import { removeSearchParameters } from '../store/slices/searchParametersSlice';
import { SERVER_URL } from "../const";
import PostCard from '../posts/PostCard';
import { fetchWithAuth } from '../utils/fetchWithAuth';


function UserPosts({ isUpdating }) {
  const dispatch = useDispatch();
  const curUser = useSelector((state) => state.user);

  const [posts, setPosts] = useState([]);
  const [countPosts, setCountPosts] = useState(0);
  const [limit, setLimit] = useState(10);

  useEffect(() => {
    const params = new URLSearchParams({ page: 1, orderBy: '', filterStatus: '', search: '', filterCategory: '', filterDate: '' });
    fetchWithAuth(`${SERVER_URL}/api/posts/own-posts?` + params, 
      { method: 'GET', headers: { 'token': curUser.token } })
      .then((response) => {
        if (!response.ok) { throw response; }
        return response.json();
      })
      .then((data) => {
        const items = Array.isArray(data?.posts) ? data.posts : (Array.isArray(data) ? data : []);
        setPosts(items);
        setCountPosts(Number(data?.pagination?.count || items.length || 0));
        setLimit(Number(data?.pagination?.size || 10));
      })
      .catch((err) => {
        console.log('err', err, err.body);
      });
  }, [isUpdating, curUser?.id]);

  // Load current user's posts
  useEffect(() => {
    if (!curUser || !curUser.id) return;
    const controller = new AbortController();

    async function load() {
      try {
        // Try GET with query first
        let res = await fetchWithAuth(`${SERVER_URL}/api/posts?limit=${limit}&page=1&authorId=${curUser.id}`, {
          method: 'GET',
          headers: { 'Content-Type': 'application/json' },
          signal: controller.signal
        });

        // If backend expects POST with filters, fallback
        if (!res || (!res.rows && !Array.isArray(res.posts) && !Array.isArray(res))) {
          res = await fetchWithAuth(`${SERVER_URL}/api/posts`, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({
              limit,
              page: 1,
              sort: { createdAt: 'DESC' },
              filter: { authorId: curUser.id }
            }),
            signal: controller.signal
          });
        }

        const list = res?.rows || res?.posts || (Array.isArray(res) ? res : []);
        setPosts(Array.isArray(list) ? list : []);
        setCountPosts(res?.count ?? (Array.isArray(list) ? list.length : 0));
      } catch (e) {
        console.error('Failed to load user posts', e);
        setPosts([]);
      }
    }
    load();
    return () => controller.abort();
  }, [curUser?.id, limit, isUpdating]);

  if (!Array.isArray(posts) || posts.length === 0) return null;
  return (
    <div className='post_comments_outer main_page'>
      {posts.map((post) => <PostCard key={post.id} post={post} />)}
    </div>
  );
}

export default UserPosts;
