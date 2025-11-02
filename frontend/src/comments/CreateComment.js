// frontend/src/comments/CreateComment.js
import React, { useState } from 'react';
import { useParams } from 'react-router-dom';
import { useDispatch } from 'react-redux';
import { SERVER_URL } from '../const';
import { fetchWithAuth } from '../utils/fetchWithAuth';
import { clearUser } from '../store/slices/userSlice';

export default function CreateComment({ postId: initPostId, replyToId: initReplyToId = null, onCreated, repliedComment = null, setRepliedComment, goToRef }) {
  const [content, setContent] = useState('');
  const [sending, setSending] = useState(false);
  const dispatch = useDispatch();
  const { id: routePostId } = useParams();
  const postId = initPostId || routePostId;
  const replyToId = (repliedComment && repliedComment.id) || initReplyToId || null;


  if (!postId) return null;

  const submit = async (e) => {
    e?.preventDefault?.();
    if (!content.trim()) return;

    setSending(true);
    try {
      const body = { content: content.trim() };

      const url = replyToId ? `${SERVER_URL}/api/comments/${replyToId}/comment` : `${SERVER_URL}/api/posts/${postId}/comments`;
      const res = await fetchWithAuth(url, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(body)
      });

      if (res.status === 401) {
        alert('Сессия истекла. Войдите заново.');
        try { dispatch(clearUser()); } catch {}
        return;
      }

      if (!res.ok) {
        const txt = await res.text().catch(() => '');
        console.error('Create comment failed:', txt || res.status);
        alert('Failed to create comment');
        return;
      }

      let data = {};
      try { data = await res.json(); } catch {}

      const comment =
        data?.comment ||
        data?.data ||
        (Array.isArray(data?.comments) ? data.comments[0] : null) ||
        data;

      if (comment && onCreated) onCreated(comment);
      setContent('');
      try { window.dispatchEvent(new CustomEvent('comment:created', { detail: { id: comment?.id, postId } })); } catch {}
    } catch (err) {
      console.error(err);
      alert('Failed to create comment');
    } finally {
      setSending(false);
    }
  };

  return (
    <form className='create_comment' onSubmit={submit}>
      <h3 className='title'>Leave your answer</h3>
      {replyToId ? (
        <div className='replying_to'>Replying to @{repliedComment?.author?.login || 'Unknown'} <button type='button' className='button' onClick={() => setRepliedComment && setRepliedComment(null)}>Cancel</button></div>
      ) : null}
      <textarea
        value={content}
        onChange={e => setContent(e.target.value)}
        placeholder='Answer...'
      />
      <div className='actions'>
        <button type='submit' className='button positive' disabled={sending}>
          {sending ? 'Sending…' : 'Create comment'}
        </button>
      </div>
    </form>
  );
}
