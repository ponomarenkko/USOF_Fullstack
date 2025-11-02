// frontend/src/comments/CommentCard.js
const defaultAvatar = '/images/default-avatar.png';
import React, { useState, useEffect } from 'react';
import { deleteComment } from './comment_tools';
import { useSelector, useDispatch } from 'react-redux';
import PostImages from "../tools/PostImages";
import { getSrc, getDateString } from "../tools/tools_func";
import { SERVER_URL } from "../const";
import { fetchWithAuth } from '../utils/fetchWithAuth';
import { clearUser } from '../store/slices/userSlice';

function CommentCard({ comment, isPostActive, innerRef, goToRef, replyComment, parentComment, postAuthorId, onDeleted }) {
  const dispatch = useDispatch();
  const [curComment, setCurComment] = useState(comment);
  const [isRemoved, setIsRemoved] = useState(false);

  if (isRemoved || curComment?.status === 'deleted' || curComment?.content == null) {
    return null;
  }

  const authorLogin = curComment?.author?.login ?? 'Unknown';
  const authorRole  = curComment?.author?.role ?? '';
  const avatarSrc   = getSrc(curComment?.author?.profilePicture || defaultAvatar);

  const userSlice = useSelector(s => s?.user) || {};
  const curUser = userSlice.user || userSlice || null;

  const initialOwnerId = postAuthorId ?? curComment?.postAuthorId ?? curComment?.post?.author?.id ?? curComment?.post?.userId ?? null;
  const [ownerId, setOwnerId] = useState(initialOwnerId);

  useEffect(() => {
    if (!ownerId && curComment?.postId) {
      fetchWithAuth(`${SERVER_URL}/api/posts/${curComment.postId}`)
        .then(r => r.ok ? r.json() : null)
        .then(data => {
          const p = data?.post || data;
          const id = p?.author?.id ?? p?.userId ?? null;
          if (id) setOwnerId(id);
        })
        .catch(() => {});
    }
  }, [ownerId, curComment?.postId]);

  const canDeleteComment =
    (curUser?.role === 'admin') || (!!curUser?.id && !!ownerId && curUser.id === ownerId);

  return (
    <div ref={(el) => innerRef[comment.id] = el}>
      {!!curComment?.repliedComment && (
        <div className='replied_comment' onClick={() => goToRef(curComment.repliedComment.id)}>
          <div className='login'>{curComment?.repliedComment?.author?.login ?? 'Unknown'}</div>
          <div className='content'>{curComment?.repliedComment?.content ?? ''}</div>
        </div>
      )}

      <div className="post_card comment_card comment_box">
        <div className="header">
          <div className="extra_data">
            <div className="user_icon_container">
              <div className="user_icon_role_outer">
                <span className="user_icon_role">{authorRole}</span>
                <div className="user_icon_outer">
                  <img src={avatarSrc} alt="avatar" />
                </div>
              </div>
              <span>{authorLogin}</span>
            </div>
            <span className='delimiter'>·</span>
            <span>{getDateString(curComment?.createdAt)}</span>
            <span className='delimiter'>·</span>
            <span>{curComment?.status ?? ''}</span>
          </div>

          <div className='button_outer'>
            <div className="button_container for_comment">
              <span onClick={() => replyComment && replyComment(curComment)} className="like_outer">
                <iconify-icon icon="bi:reply" />
              </span>
            </div>
          </div>
        </div>

        <div className='content_actions'>
          {canDeleteComment && (
            <button
              className='delete_comment_button'
              onClick={async (e) => {
                e.preventDefault();
                try {
                  await deleteComment(curComment.id, curComment.postId);
                  setIsRemoved(true);
                  onDeleted && onDeleted(curComment.id);
                  try { window.dispatchEvent(new CustomEventtt('comment:deleted', { detail: { id: curComment.id, postId: curComment.postId } })); } catch {}
                } catch (err) {
                  if (err?.code === 'AUTH') {
                    alert('Сессия истекла. Войдите заново.');
                    try { dispatch(clearUser()); } catch {}
                  } else {
                    console.error(err);
                    alert(err.message || 'Failed to delete comment');
                  }
                }
              }}
            >
              Delete
            </button>
          )}
        </div>

        <div className='content'>{(curComment?.content ?? '').trim() || '[deleted]'}</div>
        <PostImages images={Array.isArray(curComment?.images) ? curComment.images : []} />
      </div>
    </div>
  );
}

export default CommentCard;
