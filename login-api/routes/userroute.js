import express from "express";
import {
  getAllUser,
  getLoggedInUser,
  loginUser,
  registerUser,
} from "../controller/usercontroller.js";
import { verifyToken } from "../middleware/authmiddleware.js";

const router = express.Router();

router.get("/", getAllUser);
router.get("/me", verifyToken, getLoggedInUser);
router.post("/register", registerUser);
router.post("/login", loginUser);

export default router;
