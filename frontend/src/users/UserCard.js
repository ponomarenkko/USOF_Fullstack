import React from 'react';
import { Link } from "react-router-dom";
import { useSelector } from 'react-redux';
import { deleteUserById } from "./user_tools";
import { getSrc } from "../tools/tools_func";
import { getAvatarUrl } from '../utils/avatar';

function UserCard({ user }) {
  const curUser = useSelector((state) => state.user);

  const canManage = curUser?.role === 'admin' || (curUser?.id && user?.id && curUser.id === user.id);
  const canDeleteAdmin = curUser?.role === 'admin';

  function handleDelete() {
    if (!user?.id) return;
    if (!confirm('Delete this user?')) return;
    // success callback triggers global 'user-deleted' event inside deleteUserById
    deleteUserById(user.id, curUser, () => {}, () => {});
  }

  return (
    <div className="user_card">
      <div className="inner">
        <div className="top">
          <div className="user_icon_role_outer">
            <span className="user_icon_role">{user?.role}</span>
            <div className="user_icon_outer">
              <img src={getAvatarUrl(user)} alt="avatar" />
            </div>
          </div>
          <div className='info'>
            <div className='login'>{user?.login}</div>
            <div>{user?.fullName}</div>
            <div>{user?.email}</div>
            <div className='login'>{user?.rating}</div>
            <div>{user?.status}</div>
          </div>
        </div>
        <div className="actions">
          {canDeleteAdmin && <button className="button danger" onClick={handleDelete}>Delete</button>}
        </div>
      </div>
    </div>
  );
}

export default UserCard;