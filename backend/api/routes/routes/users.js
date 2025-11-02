import express from "express";
import UsersController from "../../controllers/UsersController.js";

import {
  getDataFromToken,
  getFilterRules,
  getPaginationParams,
  getSortRules,
  getUserByLogin,
  getUserByToken,
  getUsersByIds,
  getUsersByLogins,
  getUserById,
} from "../../middlewares/getters.js";

import {
  fullNameRegisterValidator,
  paginationValidator,
  paramLoginValidator,
  paramTokenValidator,
  querySortValidator,
  tokenValidator,
  queryLoginsValidator,
  queryIdsValidator,
  paramIdValidator,
  queryFilterValidator,
} from "../../middlewares/validators.js";
import createParamObligatoryValidator from "../../middlewares/validators/createParamObligatoryValidator.js";

import loginUpdateValidator from "../../middlewares/validators/loginUpdateValidator.js";
import { checkAdmin, checkTokenSession, checkTokenDelete, checkEmailOrLoginExists } from "../../middlewares/checkers.js";
import { validationErrorHandler } from "../../errors/handlers.js";
import upload, { compressImage } from "../../middlewares/imageUploader.js";

const router = express.Router();

// Send delete confirmation token to email
router.post(
  `/delete`,
  tokenValidator,
  validationErrorHandler,
  getDataFromToken,
  getUserByToken,
  UsersController.sendDeleteToken,
);

// Update own profile (fullName/login/avatar)
router.patch(
  `/`,
  upload.singleWithHandler(`avatar`),
  fullNameRegisterValidator,
  loginUpdateValidator,
  validationErrorHandler,
  getDataFromToken,
  getUserByToken,
  checkTokenSession,
  checkEmailOrLoginExists,
  compressImage,
  UsersController.changeInfo,
);

// Get users list with sorting/filtering/pagination
router.get(
  `/`,
  paginationValidator,
  querySortValidator,
  queryFilterValidator,
  validationErrorHandler,
  getPaginationParams,
  getSortRules(`users`),
  getFilterRules(`users`),
  UsersController.getAll,
);

// Get current user by token
router.get(
  `/token`,
  tokenValidator,
  validationErrorHandler,
  getDataFromToken,
  getUserByToken,
  checkTokenSession,
  UsersController.getOne,
);

// Get users by logins
router.get(
  `/logins`,
  queryLoginsValidator,
  validationErrorHandler,
  getUsersByLogins,
  UsersController.getArray,
);

// Get user by login
router.get(
  `/login/:login`,
  paramLoginValidator,
  validationErrorHandler,
  getUserByLogin,
  UsersController.getOne,
);

// Get users by ids
router.get(
  `/ids`,
  queryIdsValidator,
  validationErrorHandler,
  getUsersByIds,
  UsersController.getArray,
);

// Get user by id
router.get(
  `/id/:id`,
  paramIdValidator,
  validationErrorHandler,
  getUserById,
  UsersController.getOne,
);

// Delete account by deletion token (confirm link)
router.delete(
  `/delete/:token`,
  paramTokenValidator,
  validationErrorHandler,
  getDataFromToken,
  getUserByToken,
  checkTokenDelete,
  UsersController.delete,
);

// Admin: delete user by id
router.delete(
  `/:id`,
  createParamObligatoryValidator('id', 'User id'),
  validationErrorHandler,
  getDataFromToken,
  getUserByToken,
  checkAdmin,
  getUserById,
  UsersController.delete,
);

export default router;
