// frontend/src/posts/PostComments.js
import React, { useEffect, useMemo, useState } from 'react';
import CommentCard from '../comments/CommentCard';
import { SERVER_URL } from '../const';
import { fetchWithAuth } from '../utils/fetchWithAuth';

/**
 * Версия с древовидными комментариями, корректным счётчиком и
 * агрегацией всех страниц (size=50 из-за валидатора на бэке).
 */
export default function PostComments({ post, isPostActive = true, innerRef = {}, goToRef = () => {}, replyComment }) {
  const postId = post?.id;
  const [comments, setComments] = useState([]);
  const [loading, setLoading] = useState(false);

  // грузим ВСЕ страницы по 50
  const load = async () => {
    if (!postId) return;
    setLoading(true);
    try {
      const PAGE_SIZE = 50;
      let page = 1;
      let totalPages = 1;
      const all = [];

      do {
        const res = await fetchWithAuth(`${SERVER_URL}/api/posts/${postId}/comments?page=${page}&size=${PAGE_SIZE}`);
        if (!res.ok) throw new Error(`Failed to load comments: page ${page}`);
        const data = await res.json();
        const chunk = Array.isArray(data?.comments) ? data.comments : (Array.isArray(data) ? data : []);
        all.push(...chunk);
        totalPages = Number(data?.pagination?.totalPages || 1);
        page += 1;
      } while (page <= totalPages);

      // нормализация parentId (API иногда присылает commentId)
      const normalized = all.map(c => ({ ...c, parentId: c?.parentId ?? c?.commentId ?? null }));
      setComments(normalized);
    } catch (e) {
      console.error(e);
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => { load(); }, [postId]);

  // перезагрузка при событиях создания/удаления
  useEffect(() => {
    const onDeleted = () => load();
    const onCreated = () => load();
    window.addEventListener('comment:deleted', onDeleted);
    window.addEventListener('comment:created', onCreated);
    return () => {
      window.removeEventListener('comment:deleted', onDeleted);
      window.removeEventListener('comment:created', onCreated);
    };
  }, [postId]);

  // быстрый доступ по id
  const byId = useMemo(
    () => Object.fromEntries((comments || []).map(c => [c.id, c])),
    [comments]
  );

  // Активные комментарии: считаем только те, у которых content != null.
  // Если родителя нет среди активных — поднимаем в корень, чтобы дерево не ломалось.
  const activeComments = useMemo(() => {
    const list = (comments || []).filter(c => c && c.content != null);
    const activeIds = new Set(list.map(c => c.id));
    return list.map(c => ({
      ...c,
      parentId: (c.parentId != null && activeIds.has(c.parentId)) ? c.parentId : null
    }));
  }, [comments]);

  const activeCount = activeComments.length;

  // строим карту детей: childrenMap[parentId] = [child...]
  const childrenMap = useMemo(() => {
    const map = {};
    (activeComments || []).forEach((c) => {
      const pid = c.parentId ?? null;
      if (!map[pid]) map[pid] = [];
      map[pid].push(c);
    });
    // сортировка по дате (по желанию)
    Object.values(map).forEach(arr => arr.sort((a, b) => new Date(a.createdAt) - new Date(b.createdAt)));
    return map;
  }, [activeComments]);

  // рекурсивный рендер узла дерева
  function RenderThread({ comment, depth = 0 }) {
    const padding = Math.min(depth, 10) * 16; // 16px на уровень
    return (
      <div className='comment_thread' style={{ paddingLeft: padding }}>
        <CommentCard
          key={comment.id}
          comment={comment}
          parentComment={byId[comment.parentId] || null}
          postAuthorId={post?.userId || post?.author?.id || null}
          onDeleted={(deletedId) => setComments(prev => (prev || []).filter(c => c.id !== deletedId))}
          isPostActive={isPostActive}
          innerRef={innerRef}
          goToRef={goToRef}
          replyComment={replyComment}
        />
        {(childrenMap[comment.id] || []).map(child => (
          <RenderThread key={child.id} comment={child} depth={depth + 1} />
        ))}
      </div>
    );
  }

  const roots = (childrenMap[null] || childrenMap[undefined] || []);

  return (
    <div className='post_comments_outer'>
      <h2 className='title'>{activeCount} comments</h2>
      {loading && <div className='small_message'>Loading comments…</div>}
      {roots.map((comment) => (
        <RenderThread key={comment.id} comment={comment} depth={0} />
      ))}
    </div>
  );
}
