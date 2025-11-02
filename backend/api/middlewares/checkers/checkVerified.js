import ServerError from "../../errors/ServerError.js";

// Verification temporarily disabled: always allow access
export default (req, res, next) => {
    return next();
};
