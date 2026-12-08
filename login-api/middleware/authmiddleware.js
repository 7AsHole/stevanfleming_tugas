import jwt from "jsonwebtoken";

export function verifyToken(req, res, next) {
  const authHeader = req.headers.authorization;
  const token = authHeader && authHeader.startsWith("Bearer ")
    ? authHeader.split(" ")[1]
    : null;

  if (!token) {
    return res.status(401).json({
      message: "Access token tidak ditemukan",
    });
  }

  try {
    const decoded = jwt.verify(
      token,
      process.env.JWT_SECRET || "secret_key_dev"
    );
    req.user = decoded;
    return next();
  } catch (err) {
    return res.status(403).json({
      message: "Access token tidak valid atau sudah kedaluwarsa",
    });
  }
}
