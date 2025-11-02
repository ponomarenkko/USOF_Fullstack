import jwt from "jsonwebtoken";
import ServerError from "../../errors/ServerError.js";

export default async (req, res, next) => {
  try {
    // Accept token from multiple places for GET and other methods:
    // 1) body.token (legacy)
    // 2) Authorization: Bearer <token>
    // 3) header: token
    // 4) query.token
    let raw = null;
    // body
    if (req?.body && typeof req.body.token === "string" && req.body.token.trim()) {
      raw = req.body.token.trim();
    }
    // Authorization header
    if (!raw && req.headers && typeof req.headers.authorization === "string") {
      const m = req.headers.authorization.match(/^Bearer\s+(.+)$/i);
      if (m) raw = m[1].trim();
    }
    // token header
    if (!raw && req.headers && typeof req.headers.token === "string") {
      raw = req.headers.token.trim();
    }
    // query
    if (!raw && req.query && typeof req.query.token === "string" && req.query.token.trim()) {
      raw = req.query.token.trim();
    }
    if (!raw) {
      return next(new ServerError(`Token required`, 401));
    }
    // Verify token
    req.token = jwt.verify(raw, process.env.JWT_KEY);
  } catch (err) {
    return next(new ServerError(`Invalid or expired token`, 401));
  }
  return next();
};
