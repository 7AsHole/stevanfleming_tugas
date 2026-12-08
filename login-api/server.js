const express = require('express');
const cors = require('cors');
const mysql = require('mysql2/promise');

const app = express();
app.use(cors());
app.use(express.json());

// Sesuaikan user/password MySQL kamu
const db = mysql.createPool({
    host: 'localhost',
    user: 'root',
    password: '',
    database: 'db_login',
    waitForConnections: true,
    connectionLimit: 10
});

app.post('/api/login', async (req, res) => {
    try {
        const { nama_user, pass_user } = req.body;
        if (!nama_user || !pass_user) {
            return res.status(400).json({
                status: false,
                message: 'Username dan password harus diisi'
            });
        }
        const [rows] = await db.query(
            `SELECT id_pengguna, nama_user
             FROM pengguna
             WHERE nama_user = ? AND pass_user = ?`,
            [nama_user, pass_user]
        );
        if (rows.length === 0) {
            return res.status(401).json({
                status: false,
                message: 'Username atau password salah'
            });
        }
        return res.status(200).json({
            status: true,
            message: 'Login berhasil',
            data: rows[0]
        });
    } catch (error) {
        console.error('Error Login:', error);
        return res.status(500).json({
            status: false,
            message: 'Terjadi kesalahan pada server'
        });
    }
});

const PORT = 3000;
app.listen(PORT, '0.0.0.0', () => console.log(`Server jalan di http://localhost:${PORT}`));