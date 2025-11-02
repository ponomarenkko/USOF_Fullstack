import React, { useState, useEffect } from 'react';
import { useParams, Link } from "react-router-dom";
import { SERVER_URL } from "../const";
import { fetchWithAuth } from '../utils/fetchWithAuth';

function EmailConfirmation() {
    let { token } = useParams();
    token = token.replaceAll('dot', '.');

    const [message, setMessage] = useState('Processing request...');

    useEffect(() => {
        fetchWithAuth(SERVER_URL + `/api/auth/verify/${token}`, {
            method: 'PATCH'
        })
        .then((response) => {
            if (!response.ok) {
                throw response;
            }
            else {
                setMessage('Email was successfully verified');
            }
        })
        .catch((err) => {
            console.log('err', err, err.body);
            switch(err.status) {
                case 401:
                    return err.json();
                default:
                    console.error('API error: redirect to /error suppressed');
            }
        })
        .then((err) => {
            if (err && err.message) {
                setMessage(err.message);
            }
        }); 
    }, []);

    return (
        <div className='display_center'>
            <div className='post_card no_hr user_form'> 
                <div className='main_message'>{message}</div>
                <div className='auth_link'>
                    <Link to={'/login'}>
                        Go to the login page
                    </Link>
                </div>
            </div>
        </div>
    );
}

export default EmailConfirmation;
