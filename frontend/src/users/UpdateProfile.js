// frontend/src/users/UpdateProfile.js
import React, { useEffect, useState } from "react";
import { useDispatch, useSelector } from "react-redux";
import { SERVER_URL } from "../const";
import { fetchWithAuth } from "../utils/fetchWithAuth";
import {
  validateEmail,
  validateFullName,
  validateLogin,
  validatePassword,
  checkPasswordConfirmation,
} from "../tools/dataValidation";

function UpdateProfile() {
  const dispatch = useDispatch(); // если не нужен — можно удалить
  const curUser = useSelector((state) => state.user);

  const [login, setLogin] = useState("");
  const [email, setEmail] = useState("");
  const [fullName, setFullName] = useState("");
  const [profilePicture, setProfilePicture] = useState(null); // File
  const [password, setPassword] = useState("");
  const [passwordConfirmation, setPasswordConfirmation] = useState("");

  const [loginError, setLoginError] = useState("");
  const [emailError, setEmailError] = useState("");
  const [fullNameError, setFullNameError] = useState("");
  const [passwordError, setPasswordError] = useState("");
  const [passwordConfirmationError, setPasswordConfirmationError] = useState("");

  useEffect(() => {
    if (!curUser) return;
    setLogin(curUser.login || "");
    setEmail(curUser.email || "");
    setFullName(curUser.fullName || "");
  }, [curUser]);

  function onFileChange(e) {
    const file = e?.target?.files?.[0] || null;
    setProfilePicture(file);
  }

  function isDataValid() {
    let ok = true;
    if (!validateLogin(login, setLoginError)) ok = false;
    if (!validateEmail(email, setEmailError)) ok = false;
    if (!validateFullName(fullName, setFullNameError)) ok = false;

    if (password) {
      if (!validatePassword(password, setPasswordError)) ok = false;
      if (
        !checkPasswordConfirmation(
          password,
          passwordConfirmation,
          setPasswordConfirmationError
        )
      )
        ok = false;
    } else {
      setPasswordError("");
      setPasswordConfirmationError("");
    }
    return ok;
  }

  async function handleSubmit(e) {
    e.preventDefault();
    if (!isDataValid()) return;

    try {
      const fd = new FormData();
      fd.append("login", login);
      fd.append("email", email);
      fd.append("fullName", fullName);
      if (password) {
        fd.append("password", password);
        fd.append("repeatPassword", passwordConfirmation);
      }
      if (profilePicture) {
        fd.append("avatar", profilePicture);
      }

      // Обновление пользователя
      const res = await fetchWithAuth(
        `${SERVER_URL}/api/users`,
        {
          method: "PATCH",
          body: fd,
        }
      );

      if (!res || (res.status && res.status >= 400)) {
        let msg = "Failed to update profile";
        try {
          const payload = typeof res.json === "function" ? await res.json() : null;
          if (payload?.message) msg = payload.message;
        } catch {}
        alert(msg);
        return;
      }

      // Если API возвращает JSON пользователя — можно обновить стор здесь
      try {
        const data = await res.json();
        console.log("Profile updated", data);
      } catch {}

      alert("Profile updated");
    } catch (err) {
      console.error("Network error", err);
      alert("Network error");
    }
  }

  return (
    <div className="user_form" style={{ padding: 24, maxWidth: 820 }}>
      <h2 style={{ marginTop: 0, marginBottom: 20 }}>Update profile</h2>

      <form onSubmit={handleSubmit} className="profile_form">
        <div className="form_row">
          <label>Login</label>
          <input
            type="text"
            value={login}
            onChange={(e) => setLogin(e.target.value)}
            placeholder="your_login"
          />
          {loginError && <div className="error">{loginError}</div>}
        </div>

        <div className="form_row">
          <label>Email</label>
          <input
            type="email"
            value={email}
            onChange={(e) => setEmail(e.target.value)}
            placeholder="email@example.com"
          />
          {emailError && <div className="error">{emailError}</div>}
        </div>

        <div className="form_row">
          <label>Full name</label>
          <input
            type="text"
            value={fullName}
            onChange={(e) => setFullName(e.target.value)}
            placeholder="John Wick"
          />
          {fullNameError && <div className="error">{fullNameError}</div>}
        </div>

        <div className="form_row file_row">
          <label>Avatar</label>
          <input type="file" accept="image/*" onChange={onFileChange} />
        </div>

        <div className="form_row two_cols">
          <div>
            <label>New password (optional)</label>
            <input
              type="password"
              value={password}
              onChange={(e) => setPassword(e.target.value)}
              placeholder="••••••••"
            />
          </div>
          <div>
            <label>Repeat password</label>
            <input
              type="password"
              value={passwordConfirmation}
              onChange={(e) => setPasswordConfirmation(e.target.value)}
              placeholder="••••••••"
            />
          </div>
        </div>

        {(passwordError || passwordConfirmationError) && (
          <div className="error_row">
            {passwordError && <div className="error">{passwordError}</div>}
            {passwordConfirmationError && (
              <div className="error">{passwordConfirmationError}</div>
            )}
          </div>
        )}

        <div className="form_actions">
          <button type="submit" className="button">
            Update profile
          </button>
        </div>
      </form>
    </div>
  );
}

export default UpdateProfile;