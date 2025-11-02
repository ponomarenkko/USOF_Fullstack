import React, { useState, useEffect } from 'react';
import { Link } from "react-router-dom";
import { useSelector, useDispatch } from 'react-redux';
import { setReset, removeSearchParameters } from '../store/slices/searchParametersSlice';
import { SERVER_URL } from "../const";
import PageIndexContainer from "../filters/PageIndexContainer";
import CategoryCard from "./CategoryCard";
import { fetchWithAuth } from '../utils/fetchWithAuth';

function AllCategoriesPage() {
    const dispatch = useDispatch();
    const curUser = useSelector((state) => state.user);
    const searchParameters = useSelector((state) => state.searchParameters);

    const [categories, setCategories] = useState([]);
    const [countCategories, setCountCategories] = useState(0);
    const [limit, setLimit] = useState(10);

    
    const [totalPages, setTotalPages] = useState(1);
useEffect(() => {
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
        fetchWithAuth(SERVER_URL + '/api/categories?' + new URLSearchParams(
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
            setCategories(Array.isArray(response.categories) ? response.categories : []);
            setCountCategories(response.pagination?.totalRecords ?? 0);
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
    
    return (
        <div className='main_page category_page'> 
            <h2>Categories</h2>
            {
                curUser.role === 'admin' && 
                <Link to={'/create-category'} className="button main_button">
                    Create category
                </Link>
            }
            <div className='category_search_container'>
                
                
            </div>
            {
                (Array.isArray(categories) && categories.length !== 0) 
                ? <>
                    {categories.map((category) => (
                        <CategoryCard key={category.id} category={category} />
                    ))}
                    <PageIndexContainer numberOfPages={totalPages}/>
                </>
                : <p>No categories found</p>
            }
        </div>
    );
}

export default AllCategoriesPage;
