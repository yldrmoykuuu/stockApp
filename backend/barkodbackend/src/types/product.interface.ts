// src/models/product.interface.ts

// dbo.Products tablosunun tüm sütunlarını temsil eden interface
export interface IBarcodeProduct {
    // PK (Primary Key)
    ProductId: number; 
    
    // String alanları
    BarcodeNo: string;
      Price: number;
    ProductName: string;
    StockCode: string;
    Stock: string; 
}