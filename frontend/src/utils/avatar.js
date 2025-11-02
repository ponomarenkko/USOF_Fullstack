// Unified avatar URL with default fallback
import defaultAvatar from '../images/avatar.png';
import { getSrc } from '../tools/tools_func';

export function getAvatarUrl(user) {
  if (!user) return defaultAvatar;
  try {
    if (user.profilePicture) return getSrc(user.profilePicture);
    if (user.avatar)         return getSrc(user.avatar);
  } catch {}
  return defaultAvatar;
}

export function getAvatarImgProps(user) {
  const src = getAvatarUrl(user);
  return {
    src,
    alt: 'avatar',
    onError: (e) => { e.currentTarget.src = defaultAvatar; }
  };
}
