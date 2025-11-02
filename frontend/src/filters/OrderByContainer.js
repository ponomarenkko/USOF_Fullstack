import React from 'react';
import { useSelector, useDispatch } from 'react-redux';
import { resetPage, setOrderBy } from '../store/slices/searchParametersSlice';

function OrderByContainer() {
  const dispatch = useDispatch();
  const orderBy = useSelector((s) => s.searchParameters.orderBy);

  const isDate = orderBy === 'date_desc' || orderBy === 'date_asc';
  const dateIsAsc = orderBy === 'date_asc';

  const setLike = () => {
    if (orderBy === 'like') return;
    dispatch(setOrderBy({ orderBy: 'like' }));
    dispatch(resetPage && resetPage());
  };

  const toggleDate = () => {
    const next = dateIsAsc ? 'date_desc' : 'date_asc';
    dispatch(setOrderBy({ orderBy: next }));
    dispatch(resetPage && resetPage());
  };

  return (
    <div className="order_by_container">
      <label>Order by</label>
      <div className="segmented">
        <button
          type="button"
          className={"seg_btn" + (orderBy === 'like' ? " active" : "")}
          onClick={setLike}
        >
          Like
        </button>
        <button
          type="button"
          className={"seg_btn" + (isDate ? " active" : "")}
          onClick={toggleDate}
          title={dateIsAsc ? "Oldest first" : "Newest first"}
        >
          {`Date ${dateIsAsc ? "↑" : "↓"}`}
        </button>
      </div>
    </div>
  );
}

export default OrderByContainer;
