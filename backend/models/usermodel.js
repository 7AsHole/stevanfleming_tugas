import db from "../database.js";

export async function getAllUsers() {
  const [rows] = await db.query(
    "SELECT id_pengguna, nama_user FROM pengguna ORDER BY id_pengguna ASC"
  );
  return rows;
}

export async function findUserById(id_pengguna) {
  const [rows] = await db.query(
    "SELECT id_pengguna, nama_user FROM pengguna WHERE id_pengguna = ? LIMIT 1",
    [id_pengguna]
  );
  return rows[0] || null;
}

export async function findUserByUsername(nama_user) {
  const [rows] = await db.query(
    "SELECT id_pengguna, nama_user, pass_user FROM pengguna WHERE nama_user = ? LIMIT 1",
    [nama_user]
  );
  return rows[0] || null;
}

export async function createUser(nama_user, pass_user) {
  const [result] = await db.query(
    "INSERT INTO pengguna (nama_user, pass_user) VALUES (?, ?)",
    [nama_user, pass_user]
  );
  return {
    id_pengguna: result.insertId,
    nama_user,
  };
}
