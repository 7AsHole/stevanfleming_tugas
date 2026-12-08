import jwt from "jsonwebtoken";
import {
  getAllUsers,
  findUserById,
  findUserByUsername,
  createUser,
} from "../models/usermodel.js";

export async function getAllUser(req, res) {
  try {
    const users = await getAllUsers();
    return res.status(200).json({
      message: "Berhasil mengambil semua data pengguna",
      users,
    });
  } catch (err) {
    return res.status(500).json({
      message: "Terjadi kesalahan pada server",
      error: err.message,
    });
  }
}

export async function getLoggedInUser(req, res) {
  try {
    const user = await findUserById(req.user.id_pengguna);

    if (!user) {
      return res.status(404).json({
        message: "Pengguna tidak ditemukan",
      });
    }

    return res.status(200).json({
      message: "Berhasil mengambil data user yang sedang login",
      user,
    });
  } catch (err) {
    return res.status(500).json({
      message: "Terjadi kesalahan pada server",
      error: err.message,
    });
  }
}

export async function registerUser(req, res) {
  try {
    const { nama_user, pass_user } = req.body || {};

    if (!nama_user || !pass_user) {
      return res.status(400).json({
        message: "nama_user dan pass_user wajib diisi",
      });
    }

    const existingUser = await findUserByUsername(nama_user);
    if (existingUser) {
      return res.status(409).json({
        message: "Username sudah terdaftar",
      });
    }

    const user = await createUser(nama_user, pass_user);

    return res.status(201).json({
      message: "User berhasil dibuat",
      user,
    });
  } catch (err) {
    return res.status(500).json({
      message: "Terjadi kesalahan pada server",
      error: err.message,
    });
  }
}

export async function loginUser(req, res) {
  try {
    const { nama_user, pass_user } = req.body || {};

    if (!nama_user || !pass_user) {
      return res.status(400).json({
        message: "nama_user dan pass_user wajib diisi",
      });
    }

    const user = await findUserByUsername(nama_user);

    if (!user || user.pass_user !== pass_user) {
      return res.status(401).json({
        message: "Username atau password salah",
      });
    }

    const payload = {
      id_pengguna: user.id_pengguna,
      nama_user: user.nama_user,
    };

    const accessToken = jwt.sign(
      payload,
      process.env.JWT_SECRET || "secret_key_dev",
      { expiresIn: process.env.JWT_EXPIRES_IN || "1d" }
    );

    return res.status(200).json({
      message: "Login berhasil",
      accessToken,
      user: payload,
    });
  } catch (err) {
    return res.status(500).json({
      message: "Terjadi kesalahan pada server",
      error: err.message,
    });
  }
}
