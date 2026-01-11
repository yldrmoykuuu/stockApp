import { pool, poolConnect, sql } from "../config/db";
import { IUser } from "../types/user.interface";

export const loginService = async (UserName: string, Password: string): Promise< IUser[] > => {
    await poolConnect;

    console.log("🔐 Servise gelen kullanıcı adı:", UserName);   
    const result = await pool.request()
        .input("p_user_name", sql.NVarChar(25), UserName)
        .input("p_password", sql.NVarChar(25), Password)
        .query(`
           Select * From dbo.login(@p_user_name, @p_password)
        `);     
    console.log("📊 SQL Sorgu Sonucu:", result.recordset)
    if (result.recordset.length === 0) {    
        
        throw new Error("Geçersiz kullanıcı adı veya şifre");
                                
    }   return result.recordset; }     ;

