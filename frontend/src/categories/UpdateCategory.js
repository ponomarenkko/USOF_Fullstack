import React, { useState } from 'react';
import { useParams, useNavigate } from "react-router-dom";
import { useSelector, useDispatch } from 'react-redux';
import { clearUser } from '../store/slices/userSlice';
import { SERVER_URL } from "../const";
import { validateTitle, validateDescription } from "../tools/dataValidation";
import { fetchWithAuth } from '../utils/fetchWithAuth';

function UpdateCategory({ setIsUpdating, curCategory, setCurCategory }) {
    const dispatch = useDispatch();
    const curUser = useSelector((state) => state.user);
    const { id: categoryId } = useParams();
    const navigate = useNavigate();

    const [title, setTitle] = useState(curCategory.title);
    const [description, setDescription] = useState(curCategory.description);

    const [titleMessage, setTitleMessage] = useState('');
    const [descriptionMessage, setDescriptionMessage] = useState('');

    return (
        <div className='post_card update_post'> 
            <h2>Update category</h2>
            <form onSubmit={handleSubmit}>
                <div className='label'>Title:</div>
                <div className='message error'>{titleMessage}</div>
                <textarea value={title} onChange={handleChangeTitle}
                            className="small" />
            
                <div className='label'>Description:</div>
                <div className='message error'>{descriptionMessage}</div>
                <textarea value={description} onChange={handleChangeDescription}
                                className="large" />
                                
                <input type="submit" value="Update category" className='button submit' />
            </form>
        </div>
    );

    function handleChangeTitle(event) {
        setTitle(event.target.value);
    }
    
    function handleChangeDescription(event) {
        setDescription(event.target.value);
    } 

    function handleSubmit(event) {
        event.preventDefault();

        setTitleMessage('');
        setDescriptionMessage('');

        if (isDataValid()) {
            fetchWithAuth(SERVER_URL + `/api/categories/${categoryId}`, {
                method: 'PATCH',
                headers: {
                    'Content-Type': 'application/json',
                    'token': curUser.token
                },
                body: JSON.stringify({ title, content: description })
            })
            .then((response) => {
                if (!response.ok) {
                    throw response;
                }
                else {
                    return response.json();
                }
            })
            .then((response) => {
                setCurCategory(response.curCategory);
                setIsUpdating(false);
                navigate('/categories');
            })
            .catch((err) => {
                console.log('err', err, err.body);
                switch(err.status) {
                    case 400:
                        return err.json();
                    case 401:
                // prevent auto-logout on passive requests
                break;
                    case 403:
                // prevent auto-logout on passive requests
                break;
                    default:
                        console.error('API error: redirect to /error suppressed');
                }
            })
            .then((err) => {
                if (err && err.message) {
                    if (err.message.includes('Title')) {
                        setTitleMessage(err.message);
                    }
                    else if (err.message.includes('Description')) {
                        setDescriptionMessage(err.message);
                    }
                    else {
                        setCurCategory(null);
                    }
                }
            }); 
        }
    }

    function isDataValid() {
        let validData = true;

        validData = validateTitle(title, setTitleMessage) && validData;
        validData = validateDescription(description, setDescriptionMessage) && validData;

        return validData;
    }
}

export default UpdateCategory;
