import React, { useEffect, useState } from 'react';
import { useParams, useNavigate } from 'react-router-dom';
import { useSelector } from 'react-redux';
import { SERVER_URL } from "../const";
import { fetchWithAuth } from '../utils/fetchWithAuth';
import CategoryPicker from '../filters/CategoryPicker';

export default function EditPost() {
  const { id } = useParams();
  const navigate = useNavigate();
  const auth = useSelector((s) => s.auth);
  const [title, setTitle] = useState('');
  const [content, setContent] = useState('');
  const [selectedCategory, setSelectedCategory] = useState(null);
  const [loading, setLoading] = useState(true);
  const [saving, setSaving] = useState(false);
  const [msg, setMsg] = useState('');
  const [err, setErr] = useState('');

  useEffect(() => {
    let cancelled = false;
    async function load() {
      setLoading(true);
      try {
        const res = await fetchWithAuth(`${SERVER_URL}/api/posts/${id}`);
        const data = await res.json();
        if (cancelled) return;
        const post = data?.post || data;
        setTitle(post?.title || '');
        setContent(post?.content || '');
        const cat = (post?.categories && post.categories[0]) || post?.category || null;
        setSelectedCategory(cat ? { id: cat.id, title: cat.title } : null);
      } catch (e) {
        if (!cancelled) setErr('Failed to load post');
      } finally {
        if (!cancelled) setLoading(false);
      }
    }
    load();
    return () => { cancelled = false; };
  }, [id]);

  async function onSave(e) {
    e.preventDefault();
    if (saving) return;
    setSaving(true); setErr(''); setMsg('');
    try {
      const body = {
        title: title?.trim(),
        content: content?.trim(),
        categories: selectedCategory?.id ? [selectedCategory.id] : [],
      };
      const res = await fetchWithAuth(`${SERVER_URL}/api/posts/${id}`, {
        method: 'PUT',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(body),
      });
      const data = (await res.json().catch(()=>null)) || {};
      if (!res.ok) throw new Error(data?.message || 'Failed to update post');
      setMsg('Post updated');
      setTimeout(() => navigate(`/posts/${id}`), 900);
    } catch(e) {
      setErr(e?.message || 'Unexpected error');
    } finally {
      setSaving(false);
    }
  }

  if (loading) return <div style={{padding:'12px 0'}}>Loading…</div>;

  return (
    <div className="edit_post_page">
      <h2>Edit post</h2>
      {msg && <div style={{marginBottom:12, padding:'10px 12px', border:'1px solid #bbf7d0', background:'#ecfdf5', color:'#065f46', borderRadius:8}}>{msg}</div>}
      {err && <div style={{marginBottom:12, padding:'10px 12px', border:'1px solid #fecaca', background:'#fef2f2', color:'#991b1b', borderRadius:8}}>{err}</div>}

      <form onSubmit={onSave}>
        <div style={{marginBottom:10}}>
          <label>Title:</label>
          <input value={title} onChange={(e)=>setTitle(e.target.value)} style={{display:'block', width:'100%', padding:'10px', borderRadius:8, border:'1px solid #d0d5dd'}} required />
        </div>
        <div style={{marginBottom:10}}>
          <label>Content:</label>
          <textarea value={content} onChange={(e)=>setContent(e.target.value)} rows={8} style={{display:'block', width:'100%', padding:'10px', borderRadius:8, border:'1px solid #d0d5dd'}} required />
        </div>
        <CategoryPicker value={selectedCategory} onChange={setSelectedCategory} label="Categories" />
        <div style={{marginTop:12}}>
          <button type="submit" disabled={saving} style={{ background:'#111827', color:'#fff', border:'1px solid #111827', borderRadius:10, padding:'10px 14px', cursor: saving ? 'not-allowed':'pointer' }}>
            {saving ? 'Saving…' : 'Save changes'}
          </button>
        </div>
      </form>
    </div>
  );
}
