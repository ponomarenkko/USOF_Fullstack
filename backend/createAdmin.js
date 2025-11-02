// backend/createAdmin.js
import path from "path";
import { fileURLToPath } from "url";
import dotenv from "dotenv";

// === 1) Грузим backend/.env ДО sequelize ===
const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);
dotenv.config({ path: path.join(__dirname, ".env") });

// === 2) Импорт sequelize из backend/api/database/db.js ===
import sequelize from "./api/database/db.js";

// === 3) bcrypt (если не соберётся — автоматом упадём на bcryptjs) ===
let bcrypt;
try {
  const mod = await import("bcrypt");
  bcrypt = mod.default || mod;
} catch {
  const mod = await import("bcryptjs");
  bcrypt = mod.default || mod;
}

const run = async () => {
  try {
    console.log("Connecting with env:", {
      host: process.env.DB_HOST,
      port: process.env.DB_PORT || 3306,
      db: process.env.DB_NAME,
      user: process.env.DB_USER,
      hasPass: !!process.env.DB_PASS,
    });

    await sequelize.authenticate();

    const { User } = sequelize.models;
    if (!User) throw new Error("User model not found");

    const saltRounds = parseInt(process.env.SALT || "10", 10);
    const hash = await bcrypt.hash("12345678", saltRounds);

    const [admin, created] = await User.findOrCreate({
      where: { login: "admin" },
      defaults: {
        login: "admin",
        email: "admin@example.com",
        fullName: "Super Admin",
        password: hash,
        role: "admin",
        verified: true,
        avatar: "uploads/avatars/default.jpg",
        rating: 0,
      },
    });

    if (!created) {
      await admin.update({
        email: "admin@example.com",
        fullName: "Super Admin",
        password: hash,
        role: "admin",
        verified: true,
      });
      console.log("✅ Admin обновлён: login=admin, password=12345678");
    } else {
      console.log("✅ Admin создан: login=admin, password=12345678");
    }
  } catch (e) {
    console.error("❌ Ошибка:", e?.message || e);
    process.exit(1);
  } finally {
    await sequelize.close();
    process.exit(0);
  }
};

run();