// src/models/user.interface.ts

// dbo.Users tablosunun sütunlarını temsil eden interface
export interface IUser {
    // PK (Primary Key)
    Id: number; 
    
    // String alanları
    UserName: string;
    Password: string; // Not: Bu alan hassastır ve API response'larında asla döndürülmemelidir.
}

