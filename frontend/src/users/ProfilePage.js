import React, { useState, useEffect } from 'react';
import { Link } from "react-router-dom";
import { useSelector, useDispatch } from 'react-redux';
import { setUser, clearUser } from '../store/slices/userSlice';
import { fetchWithAuth } from '../utils/fetchWithAuth';
import { SERVER_URL } from "../const";
import { deleteUserById } from "./user_tools";
import UpdateProfile from "./UpdateProfile";
import UserPosts from "./UserPosts";
/* FavoritesPosts removed for profile simplification */
import { getSrc } from "../tools/tools_func";

function ProfilePage() {
    const curUser = useSelector((state) => state.user);
    const dispatch = useDispatch();

    const [isUpdating, setIsUpdating] = useState(false);
    const [isFavoritesPosts, setIsFavoritesPosts] = useState(false);

    useEffect(() => {
        fetchWithAuth(SERVER_URL + `/api/users/token`, 
        {
            method: 'GET',
            headers: {}
        })
        .then((response) => {
            if (!response.ok) {
                throw response;
            }
            return response.json();
        })
        .then((data) => {
            const u = (data && (data.user || data)) || {};
            dispatch(setUser({
                id: u.id,
                login: u.login,
                email: u.email,
                fullName: u.fullName,
                profilePicture: u.profilePicture || u.avatar,
                role: u.role,
                status: u.status,
                rating: u.rating,
                token: curUser.token
            }));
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
    }, []);

    
return (
    <div className='profile_page'>
        {
            isUpdating
            ? <UpdateProfile user={curUser} successFunc={successUpdateFunc} />
            : <div className='user_page hr'>
                <div className='buttons_container'>
                    <button onClick={() => {setIsUpdating(true)}} className="button negative">
                        Update
                    </button>
                    {curUser.role === 'admin' && (
                        <Link to={'/create-user'} className="button main_button">
                            Create user
                        </Link>
                    )}
                    <span onClick={deleteAccount} className="like_outer delete">
                        <iconify-icon icon="fluent:delete-16-filled" />
                    </span>
                </div>
                <div className='user_container'>
                    <div className="user_icon_role_outer">
                        <span className="user_icon_role">{curUser.role}</span>
                        <div className="user_icon_outer">
                            <img src={getSrc(curUser.profilePicture)} alt="avatar" />
                        </div>
                    </div>
                    <div className='info'>
                        <div className='login'>{curUser.login}</div>
                        <div>{curUser.fullName}</div>
                        <div>{curUser.email}</div>
                        <div className='login'>{curUser.rating}</div>
                        <div>{curUser.status}</div>
                    </div>
                </div>
            </div>
        }
        <UserPosts isUpdating={isUpdating} />
    </div>
);
function deleteAccount() {
        deleteUserById(curUser.id, curUser,
            () => {
                dispatch(clearUser());
            },
            () => {
                dispatch(clearUser());
                /* suppressed redirect to /login */
            }
        );
    }

    function successUpdateFunc(data) {
        dispatch(setUser({
            id: data.id,
            login: u.login,
            email: u.email,
            fullName: u.fullName,
            profilePicture: u.profilePicture || u.avatar,
            role: u.role,
            status: u.status,
            rating: u.rating,
            token: curUser.token
        }));
        setIsUpdating(false);
    }
}

export default ProfilePage;