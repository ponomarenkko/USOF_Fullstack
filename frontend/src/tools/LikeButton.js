import React from "react";
import { LIKE, DISLIKE, UPDATE, DELETE } from "../const";

function LikeButton({ isLiked, handleLikeClick, isActive = true, likesCount = 0, dislikesCount = 0 }) {
    let clss = 'like_outer';
    if (!isActive) clss += ' inactive';

    const canClick = typeof handleLikeClick === 'function';

    const onLike = (e) => {
        e.preventDefault();
        if (!canClick) return;
        const action = (isLiked && isLiked.type === 'like') ? DELETE : UPDATE;
        handleLikeClick(LIKE, action);
    };

    const onDislike = (e) => {
        e.preventDefault();
        if (!canClick) return;
        const action = (isLiked && isLiked.type === 'dislike') ? DELETE : UPDATE;
        handleLikeClick(DISLIKE, action);
    };

    if (isLiked) {
        if (isLiked.type === 'like') {
            return (
                <span className='like_container'>
                    <span className="count">{likesCount}</span>
                    <span className={clss} onClick={onLike}>
                        <iconify-icon icon="ant-design:like-filled" />
                    </span>
                    <span className="count">{dislikesCount}</span>
                    <span className={clss} onClick={onDislike}>
                        <iconify-icon icon="ant-design:dislike-outlined" />
                    </span> 
                </span>
            );
        }
        else if (isLiked.type === 'dislike') {
            return (
                <span className='like_container'>
                    <span className="count">{likesCount}</span>
                    <span className={clss} onClick={onLike}>
                        <iconify-icon icon="ant-design:like-outlined" />
                    </span>
                    <span className="count">{dislikesCount}</span>
                    <span className={clss} onClick={onDislike}>
                        <iconify-icon icon="ant-design:dislike-filled" />
                    </span> 
                </span>
            );
        }
    }
    return (
        <span className='like_container'>
            <span className="count">{likesCount}</span>
            <span className={clss} onClick={onLike}>
                <iconify-icon icon="ant-design:like-outlined" />
            </span>
            <span className="count">{dislikesCount}</span>
            <span className={clss} onClick={onDislike}>
                <iconify-icon icon="ant-design:dislike-outlined" />
            </span> 
        </span>
    );
}

export default LikeButton;
