import React, { useState, useEffect } from 'react';
import { useParams } from "react-router-dom";
import { useSelector, useDispatch } from 'react-redux';
import { removeSearchParameters } from '../store/slices/searchParametersSlice';
import { SERVER_URL } from "../const";
import PageIndexContainer from "../filters/PageIndexContainer";
import OrderByContainer from "../filters/OrderByContainer";
import PostCard from '../posts/PostCard';
import { fetchWithAuth } from '../utils/fetchWithAuth';

function CategoryPosts({ isUpdating }) {
    const dispatch = useDispatch();
    const curUser = useSelector((state) => state.user);
    const searchParameters = useSelector((state) => state.searchParameters);

    const { id: categoryId } = useParams();

    const [posts, setPosts] = useState([]);
    const [countPosts, setCountPosts] = useState(0);
    const [limit, setLimit] = useState(10);

    useEffect(() => {
        dispatch(removeSearchParameters());
    }, []);

    useEffect(() => {
        fetchWithAuth(SERVER_URL + `/api/categories/${categoryId}/posts?` + new URLSearchParams({ page: searchParameters.page, size: 10 }), { method: 'GET' })
        .then((response) => { 
            if (!response.ok) {
                throw response;
            }
            return response.json();
        }).then((response) => {
            /* APPLY_MARKS_CACHE_LIST (after JSON) */
            let items = Array.isArray(response?.posts) ? response.posts : [];
            try {
                const raw = localStorage.getItem('usof_marks') || '{}';
                const cache = JSON.parse(raw);
                items = items.map(p => {
                    const m = cache[p.id];
                    return m && m.isLiked ? { ...p, isLiked: m.isLiked } : p;
                });
            } catch {}
            setPosts(items);
setCountPosts(response?.pagination?.totalRecords || 0);
            setLimit(response?.pagination?.currentRecords || 10);
        })
        .catch((err) => {
            console.log('err', err, err.body);
            if (err.status == 500) {
                console.error('API error: redirect to /error suppressed');
            }
        });
    }, [
        categoryId,
        searchParameters.page, 
        searchParameters.orderBy,  
        searchParameters.search, 
        isUpdating
    ]);

    return (
        <div className='post_comments_outer'>
            <div className='small_title'>
                {countPosts} post{countPosts != 1 && 's'}
            </div>
            <div className='filter_container'>
                                <OrderByContainer />                
            </div>
            {
                Array.isArray(posts) && posts.length !== 0 
                ? <>
                    {(Array.isArray(posts) ? posts : []).map((post) => (
                        <PostCard key={post.id} post={post} />
                    ))}
                    <PageIndexContainer numberOfPages={Math.ceil(countPosts / limit)}/>
                </>
                : <div className='small_message'></div>
            }
        </div>
    );
}

export default CategoryPosts;
