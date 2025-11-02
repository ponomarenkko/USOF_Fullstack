import sequelize from "../../database/db.js";
import ServerError from "../../errors/ServerError.js";
import { transactionErrorHandler } from "../../errors/handlers.js";
import retryError from "../../errors/RetryError.js";

/**
 * Device/session limit disabled.
 * Previously enforced max concurrent sessions per user.
 * Now this middleware always allows login.
 */
export default function checkMaxLoginDevices(req, res, next) {
    return next();
}
