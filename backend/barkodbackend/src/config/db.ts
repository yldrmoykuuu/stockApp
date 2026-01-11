import * as sql from "mssql";
import * as dotenv from "dotenv";

dotenv.config();

const config: sql.config = {
  user: process.env.DB_USER!,
  password: process.env.DB_PASSWORD!,
  server: process.env.DB_SERVER!,
  database: process.env.DB_DATABASE!,
  options: {
    encrypt: false,
    trustServerCertificate: true,
  },
};

// ❗ Sadece pool oluştur — connect'i AYRI yap
export const pool = new sql.ConnectionPool(config);

// ❗ Tek connect işlemi — tekrar connect() çağırma!
export const poolConnect = pool.connect()
  .then(() => console.log("✅ MSSQL bağlantısı başarılı"))
  .catch((err) => {
    console.error("❌ MSSQL bağlantı hatası:", err);
    process.exit(1);
  });

export { sql };
