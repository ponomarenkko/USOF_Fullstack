import React, { useState, useEffect } from 'react';
import { Link } from "react-router-dom";
import { useSelector } from 'react-redux';
import { SERVER_URL } from "../const";
import OrderByContainer from "../filters/OrderByContainer";
import CategorySelect from "../filters/CategorySelect";
import PostCard from './PostCard';
import { fetchWithAuth } from '../utils/fetchWithAuth';

function MainPage() {
    const searchParameters = useSelector((state) => state.searchParameters);
    const [posts, setPosts] = useState([]);
    const [count, setCount] = useState(0);
    const [loading, setLoading] = useState(false);
    const [error, setError] = useState(null);

    useEffect(() => {
        let cancelled = false;
        async function load() {
            setLoading(true);
            setError(null);
            setPosts([]);

            const catIds = (searchParameters.categories || []).map(c => c.id).filter(Boolean);
            const sortKey = (searchParameters.orderBy === 'like') ? 'rating' : 'date'; // backend expects rating/date
            const sort = `${sortKey}[desc]`;
            const filter = catIds.length ? `categories[${catIds.join(',')}]` : undefined;

            const query = new URLSearchParams();
            query.set('sort', sort);
            if (filter) query.set('filter', filter);

            try {
                const res = await fetchWithAuth(SERVER_URL + '/api/posts?' + query.toString(), { method: 'GET' });
                const data = await res.json();
                if (cancelled) return;

                const list = data?.posts || data?.rows || data?.data || data || [];
                const total = data?.count ?? (Array.isArray(list) ? list.length : 0);

                let finalList = Array.isArray(list) ? list.slice() : [];
                // Fallback client-side sort for date_asc if backend doesn't support it
                if (searchParameters.orderBy === 'date_asc') {
                    finalList.sort((a,b) => {
                        const ad = new Date(a.createdAt || a.date || a.publishedAt || 0).getTime();
                        const bd = new Date(b.createdAt || b.date || b.publishedAt || 0).getTime();
                        return ad - bd;
                    });
                }
                setPosts(finalList);
                setCount(Number(total) || 0);
            } catch (e) {
                if (!cancelled) setError(e?.message || 'Failed to load posts');
            } finally {
                if (!cancelled) setLoading(false);
            }
        }
        load();
        return () => { cancelled = true; };
    }, [searchParameters.orderBy, JSON.stringify(searchParameters.categories)]);

    return (
        <div className="main_page">
            <div className="filters_bar">
                <OrderByContainer />
                <CategorySelect />
                
            </div>

            {loading && <div className="loader" style={{padding:'12px 0'}}>Loading…</div>}
            {error && <div className="error" style={{color:'#b00020', padding:'8px 0'}}>{error}</div>}

            {!loading && posts.length === 0 && <div style={{opacity:.7, padding:'16px 0'}}>No posts found.</div>}

            <div className="posts_list">
                {posts.map(post => (
                    <PostCard post={post} key={post.id || post._id} />
                ))}
            </div>
            <Link className="create_fab" to="/create-post" aria-label="Create post" title="Create post">+</Link>
        </div>
    );
}

export default MainPage;
