import React, { useState } from 'react';
import { Link } from "react-router-dom";
import { useDispatch } from 'react-redux';
import { setUser } from '../store/slices/userSlice';
import { SERVER_URL, CLIENT_URL } from "../const";
import { fetchWithAuth } from '../utils/fetchWithAuth';

function Login() {
    const dispatch = useDispatch();

    function handleLoginSuccess(data) {
        try {
            const user = { ...(data?.user||{}), token: data?.token };
            dispatch(setUser(user));
        } catch (e) { console.warn('setUser failed', e); }
    }


    const [login, setLogin] = useState('');
    const [password, setPassword] = useState('');

    const [errMessage, setErrMessage] = useState('');
    const [loginMessage, setLoginMessage] = useState('');
    const [passwordMessage, setPasswordMessage] = useState('');

    return (
        <div className='display_center'>
            <div className='post_card no_hr user_form'> 
                <h2>Login</h2>
                <div className='message error'>{errMessage}</div>
                <form onSubmit={handleSubmit}>
                    <div className='label'>Login:</div>
                    <div className='message error'>{loginMessage}</div>
                    <input type="text" value={login} onChange={handleChangeLogin} className="input" />

                    <div className='label'>Password:</div>
                    <div className='message error'>{passwordMessage}</div>
                    <input type="password" value={password} onChange={handleChangePassword} className="input" />

                    <input type="submit" value="Log in" className='button submit' />          
                </form>
            </div>
        </div>
    );


    function handleChangeLogin(event) {
        setLogin(event.target.value);
    }

    function handleChangePassword(event) {
        setPassword(event.target.value);
    } 

    
    async function handleResendVerify() {
        try {
            const res = await fetchWithAuth(SERVER_URL + '/api/auth/verify-resend', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({
                    login,
                    password,
                    redirectUrl: CLIENT_URL + '/email-confirmation'
                })
            });
            if (!res.ok) {
                const err = await res.json().catch(() => ({}));
                throw new Error(err.message || 'Failed to resend verification e-mail');
            }
            alert('Verification e-mail sent. Please check your inbox/spam.');
        } catch (e) {
            console.error(e);
            setErrMessage(e.message);
        }
    }
    function handleSubmit(event) {
        event.preventDefault();

        setLoginMessage('');
        setPasswordMessage('');

        if (isDataValid()) {
            fetchWithAuth(SERVER_URL + '/api/auth/login', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify({ 
                    login,
                    password,
                    link: CLIENT_URL + '/email-confirmation' })
            })
            .then((response) => {
                if (!response.ok) { throw response; }
                return response.json();
            })
            .then((data) => {
                dispatch(setUser({
                    id: data.user?.id,
                    login: data.user?.login,
                    email: data.user?.email,
                    fullName: data.user?.fullName,
                    profilePicture: data.user?.avatar || data.user?.profilePicture,
                    role: data.user?.role,
                    status: data.user?.status,
                    rating: data.user?.rating,
                    token: data.token
                }));
            })
            .catch((err) => {
                if (err && err.status === 403) {
                    setErrMessage("E-mail не подтверждён. Нажми 'Resend verification', чтобы отправить письмо повторно.");
                    return { status: 403 };
                }
                console.log('err', err, err.body);
                switch(err.status) {
                    case 400:
                    case 403:
                        return err.json();
                    default:
                        console.error('API error: redirect to /error suppressed');
                }
            })
            .then((err) => {
                if (err && err.message) {
                    setErrMessage(err.message);
                }
            }); 
        }
    }

    function isDataValid() {
        let validData = true;

        if (!login) {
            setLoginMessage("Login is required");
            validData = false;
        }
        if (!password) {
            setPasswordMessage("Password is required");
            validData = false;
        }

        return validData;
    }
}

export default Login;
