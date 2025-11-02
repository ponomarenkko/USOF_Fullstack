// frontend/src/filters/CategorySelect.js
import React, { useEffect, useState, useRef } from 'react';
import { useSelector, useDispatch } from 'react-redux';
import { resetPage, setCategories } from '../store/slices/searchParametersSlice';
import { SERVER_URL } from "../const";
import { fetchWithAuth } from '../utils/fetchWithAuth';

function CategorySelect() {
  const dispatch = useDispatch();
  const selected = useSelector((s) => s.searchParameters.categories) || [];
  const [all, setAll] = useState([]);
  const [open, setOpen] = useState(false);
  const btnRef = useRef(null);

  useEffect(() => {
    let active = true;
    fetchWithAuth(SERVER_URL + `/api/categories?limit=100&orderBy=postsCount&orderDirection=DESC`, { method: 'GET' })
      .then((r) => r.json ? r.json() : r)
      .then((data) => {
        if (!active) return;
        const cats = data?.categories || data || [];
        setAll(Array.isArray(cats) ? cats : []);
      })
      .catch(() => {});
    return () => { active = false; };
  }, []);

  // Close dropdown on outside click
  useEffect(() => {
    function onDoc(e) {
      if (!btnRef.current) return;
      if (!btnRef.current.parentNode.contains(e.target)) setOpen(false);
    }
    if (open) document.addEventListener('click', onDoc);
    return () => document.removeEventListener('click', onDoc);
  }, [open]);

  const current = selected[0] || null;

  function choose(cat) {
    const next = cat ? [cat] : [];
    dispatch(setCategories({ categories: next }));
    dispatch(resetPage());
    setOpen(false);
  }

  return (
    <div className="order_by_container">
      <label>Category</label>
      <div className={"select_outer" + (open ? " open" : "")}>
        <button
          type="button"
          ref={btnRef}
          className="select_button"
          onClick={() => setOpen((v) => !v)}
        >
          {current ? current.title : 'All'}
          <span className="arrow">▾</span>
        </button>

        {open && (
          <div className="select_dropdown">
            <div
              className={"select_option" + (!current ? " active" : "")}
              onClick={() => choose(null)}
            >
              All
            </div>
            {all.map((cat) => (
              <div
                key={cat.id}
                className={"select_option" + (current && String(current.id) === String(cat.id) ? " active" : "")}
                onClick={() => choose(cat)}
                title={cat.description || ""}
              >
                {cat.title}
              </div>
            ))}
          </div>
        )}
      </div>
    </div>
  );
}

export default CategorySelect;
