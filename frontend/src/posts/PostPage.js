import React, { useState, useEffect, useRef } from 'react';
import { Link, useParams } from "react-router-dom";
import { useSelector, useDispatch } from 'react-redux';
import { clearUser } from '../store/slices/userSlice';
import { SERVER_URL } from "../const";
import PostComments from "./PostComments";
import { deletePostById, likeClick, favClick } from './post_tools';
import CreateComment from '../comments/CreateComment';
import UpdatePost from './UpdatePost';
import PostImages from "../tools/PostImages";
import { getSrc, getDateString } from "../tools/tools_func";
import { fetchWithAuth } from '../utils/fetchWithAuth';
import { resolveAuthorByUserId } from '../utils/resolveAuthor';
import { getAvatarUrl } from '../utils/avatar';

function PostPage() {
  const curUser = useSelector((state) => state.user);
  const dispatch = useDispatch();

  const { id: postId } = useParams();
  const [curPost, setCurPost] = useState(null);
  const [message, setMessage] = useState('Post is not found');
  const [isUpdating, setIsUpdating] = useState(false);

  const commentsRef = useRef({});
  const [repliedComment, setRepliedComment] = useState(null);

  const getAuthor = (p) =>
    p?.resolvedAuthor || p?.author || p?.user || p?.owner || p?.createdBy || null;

  // Load post
  useEffect(() => {
    fetchWithAuth(`${SERVER_URL}/api/posts/${postId}`, { method: 'GET' })
      .then((response) => {
        if (!response.ok) throw response;
        return response.json();
      })
      .then((response) => {
        let post = response.post;
        try {
          const raw = localStorage.getItem('usof_marks') || '{}';
          const cache = JSON.parse(raw);
          const m = cache[post.id];
          if (m && m.isLiked) post = { ...post, isLiked: m.isLiked };
        } catch {}
        setCurPost(post);
      })
      .catch((err) => {
        console.log('err', err);
        if (err.status !== 403) console.error('API error');
      });
  }, [postId]);

  // Resolve author by userId if missing (variant 1)
  useEffect(() => {
    const tryResolve = async () => {
      if (!curPost) return;
      const author = getAuthor(curPost);
      if (!author && curPost.userId) {
        const curLocalUser = (() => { try { return JSON.parse(localStorage.getItem('user')); } catch { return null; } })();
        const user = await resolveAuthorByUserId(curPost.userId, (curLocalUser && curLocalUser.token) || undefined);
        if (user) setCurPost(prev => (prev ? { ...prev, resolvedAuthor: user } : prev));
      }
    };
    tryResolve();
  }, [curPost?.userId]);

  // Resolve author by userId if missing (variant 2)
  useEffect(() => {
    if (curPost && !curPost.resolvedAuthor && curPost.userId) {
      (async () => {
        const localUser = (() => { try { return JSON.parse(localStorage.getItem('user')); } catch { return null; } })();
        const user = await resolveAuthorByUserId(curPost.userId, (localUser && localUser.token) || undefined);
        if (user) setCurPost(prev => ({ ...prev, resolvedAuthor: user }));
      })();
    }
  }, [curPost?.userId]);

  if (!curPost) {
    return (
      <div className='post_page'>
        <div className='small_message'>Loading post...</div>
      </div>
    );
  }

  // -------- Render data --------
  const resolvedAuthor = getAuthor(curPost);
  const authorLogin =
    (resolvedAuthor && (resolvedAuthor.login || resolvedAuthor.name || resolvedAuthor.username)) ||
    (curPost?.userId ? 'Создатель поста' : 'anonymous');

  const avatarSrc =
    resolvedAuthor?.profilePicture || resolvedAuthor?.avatar
      ? getAvatarUrl(resolvedAuthor)
      : null;

  const created = curPost?.createdAt || curPost?.publishDate || curPost?.updatedAt || null;
  const dateText = created ? getDateString(created) : '';

  // -------- Permissions (admin or author) --------
  const parseId = (v) => {
    if (v === null || v === undefined || v === '') return null;
    const n = Number(v);
    return Number.isNaN(n) ? null : n;
  };
  const role = String((curUser?.user?.role ?? curUser?.role) || '').toLowerCase();
  const isAdmin = role === 'admin';
  const userId = parseId(curUser?.user?.id ?? curUser?.id);
  const postAuthorId = parseId(curPost?.author?.id ?? curPost?.userId);
  const canEdit = isAdmin || (userId !== null && postAuthorId !== null && userId === postAuthorId);
  // -----------------------------------------------

  return (
    <div className='post_page'>
      {
        isUpdating
          ? (
            <UpdatePost
              setIsUpdating={setIsUpdating}
              curPost={curPost}
              setCurPost={setCurPost}
            />
          )
          : (
            <div className="post_card">
              <div className="header">
                <div className="extra_data">
                  <div className="user_icon_container">
                    <div className="user_icon_role_outer">
                      <span className="user_icon_role">{resolvedAuthor?.role || ''}</span>
                      <div className="user_icon_outer">
                        {avatarSrc && <img src={avatarSrc} alt="avatar" />}
                      </div>
                    </div>
                    <span>{authorLogin}</span>
                  </div>
                  <span className='delimiter'>·</span>
                  <span>{dateText}</span>
                  {curPost?.status && (
                    <>
                      <span className='delimiter'>·</span>
                      <span>{curPost.status}</span>
                    </>
                  )}
                </div>

                {canEdit && (
                  <Link
                    to={`/edit-post/${curPost?.id}`}
                    className="btn_edit_post"
                    title="Edit this post"
                  >
                    Update
                  </Link>
                )}
              </div>

              <div className='content'>{curPost?.content}</div>

              <div className="categories_container">
                {(curPost?.categories || []).map((category) => (
                  <div
                    key={category.id}
                    className="category tooltip"
                    data-title={category.description}
                    onClick={(event) => {
                      event.preventDefault();
                      window.location.href = `/categories/${category.id}`;
                    }}
                  >
                    {category.title}
                  </div>
                ))}
              </div>

              <PostImages images={(curPost?.images || [])} />
            </div>
          )
      }

      <PostComments
        post={curPost}
        isPostActive={curPost?.status === 'active'}
        goToRef={goToRef}
        commentsRef={commentsRef}
        replyComment={replyComment}
      />

      <CreateComment
        postId={postId}
        repliedComment={repliedComment}
        setRepliedComment={setRepliedComment}
        goToRef={goToRef}
      />
    </div>
  );

  // ------- helpers -------
  function goToRef(commentId) {
    if (commentsRef.current[commentId]) {
      commentsRef.current[commentId].scrollIntoView({ behavior: "smooth", block: "start" });
    }
  }

  function replyComment(comment) {
    let scrollHeight = Math.max(
      document.body.scrollHeight, document.documentElement.scrollHeight,
      document.body.offsetHeight, document.documentElement.offsetHeight,
      document.body.clientHeight, document.documentElement.clientHeight
    );
    window.scrollTo({ behavior: "smooth", top: scrollHeight });
    setRepliedComment(comment);
  }
}

export default PostPage;