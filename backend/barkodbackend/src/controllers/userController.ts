import { Request, Response } from "express";
import { loginService } from "../services/userService";

export const loginController = async (req: Request, res: Response) => {
    try {
        const { UserName, Password } = req.body;

        console.log("🔐 Login isteği alındı:", { UserName });

        // 1. Boş alan kontrolü
        if (!UserName || !Password) {
            return res.status(400).json({ message: "UserName ve Password gereklidir" });
        }

        // 2. Servisi çağır
        const users = await loginService(UserName, Password);

        // 3. Kullanıcı bulunamadıysa
        if (users.length === 0) {
            return res.status(404).json({ message: "Kullanıcı bulunamadı veya bilgiler hatalı" });
        }

        // 4. Başarılı login
        return res.json(users[0]); // ilk kullanıcıyı döndür
    } catch (err) {
        console.error("❌ LoginController Error:", err);
        return res.status(500).json({ message: "Sunucu hatası" });
    }
};
