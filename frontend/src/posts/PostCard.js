import { resolveAuthorByUserId } from '../utils/resolveAuthor';
import React, { useState, useEffect } from 'react';
import { Link } from "react-router-dom";
import { useSelector, useDispatch } from 'react-redux';
import { clearUser } from '../store/slices/userSlice';
import { setReset } from '../store/slices/searchParametersSlice';
import { deletePostById, likeClick, favClick } from './post_tools';
import LikeButton from "../tools/LikeButton";
import { getSrc, getDateString } from "../tools/tools_func";
import { fetchWithAuth } from '../utils/fetchWithAuth';
import { SERVER_URL } from '../const';
import { getAvatarUrl } from '../utils/avatar';

function PostCard({ post }) {
    const getAuthor = (p) => p?.resolvedAuthor || p?.author || p?.user || p?.owner || p?.createdBy || null;
const [resolvedAuthor, setResolvedAuthor] = useState(getAuthor(post));
const curLocalUser = (() => { try { return JSON.parse(localStorage.getItem('usof_user')); } catch { return null; } })();
let authorLogin = 'anonymous';

useEffect(() => {
  if (!resolvedAuthor && post?.userId) {
    (async () => {
      const user = await resolveAuthorByUserId(post.userId, (curLocalUser && curLocalUser.token) || undefined);
      if (user) setResolvedAuthor(user);
    })();
  }
}, [post?.userId]);

if (resolvedAuthor && (resolvedAuthor.login || resolvedAuthor.name || resolvedAuthor.username)) {
  authorLogin = resolvedAuthor.login || resolvedAuthor.name || resolvedAuthor.username;
} else if (post?.userId) {
  if (curLocalUser && Number(post.userId) === Number(curLocalUser.id)) {
    authorLogin = 'Вы (создатель поста)';
  } else {
    authorLogin = 'Создатель поста';
  }
}
 else if (post.userId) {
  if (curUser && Number(post.userId) === Number(curUser.id)) {
    authorLogin = 'Вы (создатель поста)';
  } else {
    authorLogin = 'Создатель поста';
  }
}

    const curUser = useSelector((state) => state.user);
    const dispatch = useDispatch();

    const [curPost, setCurPost] = useState(post);

    return (
        <div className="post_card">
            <Link to={`/posts/${curPost?.id}`}>
                <div className="header">
                    <div className="extra_data">
                        <div className="user_icon_container">
                            <div className="user_icon_role_outer">
                                <span className="user_icon_role">{resolvedAuthor?.role || ''}</span>
                                <div className="user_icon_outer">
                                    <img src={getAvatarUrl(resolvedAuthor)} alt="avatar" />
                                </div>
                            </div>
                            <span>{authorLogin}</span>
                        </div>
                        <span className='delimiter'>·</span>
                        <span>{getDateString(curPost.createdAt || curPost.publishDate)}</span>
                        <span className='delimiter'>·</span>
                        <span>{curPost.status}</span>
                    </div>
                    <div className='button_container'>
                        <LikeButton isLiked={curPost.isLiked} 
                                    handleLikeClick={handleLikeClick}
                                    isActive={curPost.status == 'active'}
                                    likesCount={curPost.likesCount}
                                    dislikesCount={curPost.dislikesCount} />
                        
                        {
                            (curUser.id == resolvedAuthor?.id || curUser.role === 'admin') && 
                            <span onClick={deletePost} className="like_outer delete">
                                <iconify-icon icon="fluent:delete-16-filled" />
                            </span>
                        }
                    </div>
                </div>
                <div className='title'>{curPost.title}</div>
                <div className="categories_container">
                    {curPost.categories.map((category) => (
                        <div key={category.id} 
                            className="category tooltip" data-title={category.description}
                            onClick={(event) => {
                                event.preventDefault();
                                window.location.href = `/categories/${category.id}`;
                            }}>
                            {category.title}
                        </div>
                    ))}
                </div>
                <div className='content'>{curPost.content}</div>
            </Link>
        </div>
    );

    function deletePost(event) {
        event.preventDefault();
        
        deletePostById(curPost.id, curUser,
            () => {
                dispatch(clearUser());
            },
            () => {
                dispatch(setReset({
                    reset: false
                }));
                window.location.href = '/';
            }
        );
    }

    function handleLikeClick(type, action) {
        likeClick(type, action, curPost, curUser, setCurPost, () => {dispatch(clearUser());});
    }

    function handleFavClick() {
        favClick(curPost, curUser, setCurPost, () => {dispatch(clearUser());});
    }
}

export default PostCard;
