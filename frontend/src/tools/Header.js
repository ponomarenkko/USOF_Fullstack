import React from 'react';
import { Link, NavLink } from "react-router-dom";
import { useSelector, useDispatch } from 'react-redux';
import { clearUser } from '../store/slices/userSlice';
import { getSrc } from "./tools_func";
import { SERVER_URL } from "../const";
import { fetchWithAuth } from '../utils/fetchWithAuth';

function Header() {
    const curUser = useSelector((state) => state.user);
    const dispatch = useDispatch();
    
    return (
        <header> 
            <h1><Link to={'/'}>USOF</Link></h1>
            <div className='menu_bar'>
                <NavLink to={'/'}
                        className={() => (window.location.pathname == "/" || window.location.pathname.startsWith('/posts')) ? "active" : ""}>
                    Posts
                </NavLink>
                <NavLink to={'/categories'}
                        className={({ isActive }) => isActive ? "active" : ""}>
                    Categories
                </NavLink>
                <NavLink to={'/users'} 
                        className={({ isActive }) => isActive ? "active" : ""}>
                    Users
                </NavLink>
            </div>
            {
                curUser.id 
                ? <div className='header_buttons_container'>
                    <button className="button first" onClick={logout}>Log out</button>
                    <Link to={'/profile'} className="user_icon_container">
                        <div className="user_icon_role_outer">
                            <span className="user_icon_role">{curUser.role}</span>
                            <div className="user_icon_outer">
                                <img src={getSrc(curUser.profilePicture)} alt="avatar" />
                            </div>
                        </div>
                        <span>{curUser.login}</span>
                    </Link>
                </div>
                : <div className='header_buttons_container'>
                    <Link to={'/register'} className="button negative first">
                        Create account
                    </Link>
                    <Link to={'/login'} className="button">
                        Log in
                    </Link>
                </div>
            }
        </header>
    );

    function logout() {
        fetchWithAuth(SERVER_URL + '/api/auth/logout', {
            method: 'POST',
            headers: {
                'token': curUser.token
            }
        })
        .then(() => {
            dispatch(clearUser()); try{localStorage.removeItem('usof_user')}catch(_){}
        })
        .catch((err) => {
            console.log('err', err, err.body);
            console.error('API error: redirect to /error suppressed');
        }); 
    }
}

export default Header;
