import React, { useState, useEffect } from 'react';
import { useSelector, useDispatch } from 'react-redux';
import { removeSearchParameters } from '../store/slices/searchParametersSlice';
import { SERVER_URL } from "../const";
import PageIndexContainer from "../filters/PageIndexContainer";
import OrderByContainer from "../filters/OrderByContainer";
import CategorySelect from "../filters/CategorySelect";
import PostCard from '../posts/PostCard';
import { fetchWithAuth } from '../utils/fetchWithAuth';

function FavoritesPosts({ isUpdating }) {
    const dispatch = useDispatch();
    const curUser = useSelector((state) => state.user);
    const searchParameters = useSelector((state) => state.searchParameters);

    const [posts, setPosts] = useState([]);
    const [countPosts, setCountPosts] = useState(0);
    const [limit, setLimit] = useState(10);

    useEffect(() => {
        dispatch(removeSearchParameters());
    }, []);

    useEffect(() => {
        fetchWithAuth(SERVER_URL + `/api/posts/favorites?` + new URLSearchParams(
            {
                page: searchParameters.page,
                orderBy: searchParameters.orderBy,
                filterStatus: '',
                search : searchParameters.search,
                filterCategory: searchParameters.categories.map((category => category.title)).join(','),
                filterDate: ''
            }
        ), 
        {
            method: 'GET',
            headers: {
                'token': curUser.token
            }
        })
        .then((response) => {
            if (!response.ok) {
                throw response;
            }
            return response.json();
        })
        .then((response) => {
            setPosts(response.posts);
            setCountPosts(response.pagination?.totalRecords || 0);
            setLimit(response.pagination?.currentRecords || 10);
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
    }, [
        searchParameters.page, 
        searchParameters.orderBy,  
        searchParameters.search, 
        searchParameters.categories, 
        isUpdating
    ]);

    return (
        <div className='post_comments_outer main_page'>
            <div className='small_title'>
                {countPosts} favorites post{countPosts != 1 && 's'}
            </div>
            <div className='filter_container'>
                                <CategorySelect />                <OrderByContainer />
                
            </div>
            {
                Array.isArray(posts) && posts.length !== 0 
                ? <>
                    {(Array.isArray(posts) ? posts : []).map((post) => (
                        <PostCard key={post.id} post={post} />
                    ))}
                    <PageIndexContainer numberOfPages={Math.ceil(countPosts / limit)}/>
                </>
                : <p></p>
            }
        </div>
    );
}

export default FavoritesPosts;
