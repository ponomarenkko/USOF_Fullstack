import React, { useState } from 'react';
import { useNavigate } from 'react-router-dom';
import { useSelector } from 'react-redux';
import { SERVER_URL } from "../const";
import { fetchWithAuth } from '../utils/fetchWithAuth';
import CategoryPicker from '../filters/CategoryPicker';

function CreatePost() {
  const navigate = useNavigate();
  const auth = useSelector((s) => s.auth);
  const [title, setTitle] = useState('');
  const [content, setContent] = useState('');
  const [selectedCategory, setSelectedCategory] = useState(null);
  const [successMsg, setSuccessMsg] = useState('');
  const [errorMsg, setErrorMsg] = useState('');
  const [submitting, setSubmitting] = useState(false);

  async function handleSubmit(e) {
    e.preventDefault(); // не отправляем форму браузером
    if (submitting) return;
    setSubmitting(true);
    setErrorMsg('');
    setSuccessMsg('');

    try {
      const body = { categories: selectedCategory?.id ? [selectedCategory.id] : [],
        title: title?.trim(),
        content: content?.trim(),
        categoryId: selectedCategory?.id || null,
        // categoriesIds: selectedCategory?.id ? [selectedCategory.id] : undefined,
      };

      const res = await fetchWithAuth(SERVER_URL + '/api/posts', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(body),
      });

      const data = (await res.json().catch(() => null)) || {};
      if (!res.ok) {
        throw new Error(data?.message || 'Failed to create post');
      }

      setSuccessMsg('Post created');
      setTimeout(() => navigate('/'), 1000);
    } catch (err) {
      setErrorMsg(err?.message || 'Unexpected error');
    } finally {
      setSubmitting(false);
    }
  }

  return (
    <div className="create_post_page">
      <h2>Create new post</h2>

      {successMsg && (
        <div style={{marginBottom:12, padding:'10px 12px', border:'1px solid #bbf7d0', background:'#ecfdf5', color:'#065f46', borderRadius:8}}>
          {successMsg}
        </div>
      )}
      {errorMsg && (
        <div style={{marginBottom:12, padding:'10px 12px', border:'1px solid #fecaca', background:'#fef2f2', color:'#991b1b', borderRadius:8}}>
          {errorMsg}
        </div>
      )}

      <form onSubmit={handleSubmit}>
        <div style={{marginBottom:10}}>
          <label>Title:</label>
          <input
            type="text"
            value={title}
            onChange={(e) => setTitle(e.target.value)}
            placeholder="Enter title"
            style={{display:'block', width:'100%', padding:'10px', borderRadius:8, border:'1px solid #d0d5dd'}}
            required
          />
        </div>

        <div style={{marginBottom:10}}>
          <label>Content:</label>
          <textarea
            value={content}
            onChange={(e) => setContent(e.target.value)}
            placeholder="Write your post..."
            rows={8}
            style={{display:'block', width:'100%', padding:'10px', borderRadius:8, border:'1px solid #d0d5dd'}}
            required
          />
        </div>

        <CategoryPicker
          value={selectedCategory}
          onChange={setSelectedCategory}
          label="Categories"
        />

        <div style={{marginTop:12}}>
          <button
            type="submit"
            disabled={submitting}
            style={{
              background:'#111827',
              color:'#fff',
              border:'1px solid #111827',
              borderRadius:10,
              padding:'10px 14px',
              cursor: submitting ? 'not-allowed' : 'pointer'
            }}
          >
            {submitting ? 'Creating...' : 'Create post'}
          </button>
        </div>
      </form>
    </div>
  );
}

export default CreatePost;
