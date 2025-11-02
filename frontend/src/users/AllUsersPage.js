import React, { useState, useEffect } from 'react';
import { Link } from "react-router-dom";
import { useSelector, useDispatch } from 'react-redux';
import { setReset, removeSearchParameters } from '../store/slices/searchParametersSlice';
import { SERVER_URL } from "../const";
import PageIndexContainer from "../filters/PageIndexContainer";
import UserCard from "./UserCard";
import { fetchWithAuth } from '../utils/fetchWithAuth';

function AllUsersPage() {
    const dispatch = useDispatch();
    const curUser = useSelector((state) => state.user);
    const searchParameters = useSelector((state) => state.searchParameters);

    const [users, setUsers] = useState([]);
    const [countUsers, setCountUsers] = useState(0);
    const [limit, setLimit] = useState(10);

    
    const [totalPages, setTotalPages] = useState(1);
useEffect(() => {
        dispatch(removeSearchParameters());
        if (searchParameters.reset) {
            dispatch(removeSearchParameters());
        }
        else {
            dispatch(setReset({
                reset: false
            }));
        }
    }, []);
    
    useEffect(() => {
        fetchWithAuth(SERVER_URL + '/api/users?' + new URLSearchParams(
            {
                page: searchParameters.page,
                search : searchParameters.search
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
            setUsers(Array.isArray(response.users) ? response.users : []);
            setCountUsers(response.pagination?.totalRecords ?? 0);
            setTotalPages(response.pagination?.totalPages ?? 1);
        })
        .catch((err) => {
            console.log('err', err, err.body);
            console.error('API error: redirect to /error suppressed');
        });
    }, [
        searchParameters.page, 
        searchParameters.search
    ]);


    useEffect(() => {
        function onUserDeleted(e) {
            const id = e?.detail?.userId;
            if (!id) return;
            setUsers(prev => Array.isArray(prev) ? prev.filter(u => u.id !== id) : prev);
            setCountUsers(prev => Math.max(0, (prev || 1) - 1));
        }
        window.addEventListener('user-deleted', onUserDeleted);
        return () => window.removeEventListener('user-deleted', onUserDeleted);
    }, []);
    
    return (
        <div className='main_page category_page'> 
            <h2>Users</h2>
            <div className='category_search_container'>
                
            </div>
            {
                (Array.isArray(users) && users.length !== 0) 
                ? <>
                    <div className='users_listing'>
                        {users.map((user) => (
                            <UserCard key={user.id} user={user} />
                        ))}
                    </div>
                    <PageIndexContainer numberOfPages={totalPages}/>
                </>
                : <p>No users found</p>
            }
        </div>
    );
}

export default AllUsersPage;