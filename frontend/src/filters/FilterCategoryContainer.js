import React, { useState, useEffect, useRef } from 'react';
import { useSelector, useDispatch } from 'react-redux';
import { resetPage, setCategories } from '../store/slices/searchParametersSlice';
import { SERVER_URL } from "../const";
import { fetchWithAuth } from '../utils/fetchWithAuth';

function FilterCategoryContainer() {
  const dispatch = useDispatch();
  const selected = useSelector((s) => s.searchParameters.categories) || [];
  const [all, setAll] = useState([]);
  const scrollerRef = useRef(null);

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

  function toggle(cat) {
    const exists = selected.some((c) => String(c.id) === String(cat.id));
    const next = exists ? selected.filter((c) => String(c.id) !== String(cat.id)) : [...selected, cat];
    dispatch(setCategories({ categories: next }));
    dispatch(resetPage());
  }

  return (
    <div className="category_scroller" ref={scrollerRef}>
      {all.map((cat) => {
        const active = selected.some((c) => String(c.id) === String(cat.id));
        return (
          <button
            key={cat.id}
            className={"chip" + (active ? " active" : "")}
            title={cat.description || ""}
            onClick={() => toggle(cat)}
          >
            {cat.title}
          </button>
        );
      })}
    </div>
  );
}

export default FilterCategoryContainer;
