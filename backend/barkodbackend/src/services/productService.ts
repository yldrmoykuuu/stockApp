import { pool, poolConnect } from "../config/db";
import sql from "mssql";
import { IBarcodeProduct } from "../types/product.interface";

export const getBarcodeService = async (BarcodeNo: string): Promise<IBarcodeProduct[]> => {
    
    await poolConnect;

    console.log("📦 Servise gelen barkod:", BarcodeNo);

    const result = await pool.request()
        .input("p_barcode_no", sql.NVarChar(25), BarcodeNo)
        .query(`
            SELECT *
            FROM dbo.getBarcode(@p_barcode_no)
        `);

    console.log("📊 SQL Sorgu Sonucu:", result.recordset);

    return result.recordset;
};

export const listProductsService = async (
    search?: string
): Promise<IBarcodeProduct[]> => {

    await poolConnect;

    console.log("🔍 Servise gelen arama:", search);

    const request = pool.request();

    request.input("p_search", sql.NVarChar(50), search ?? null);

    const query = `
        SELECT *
        FROM dbo.listProduct(@p_search)
    `;

    console.log("📝 Oluşturulan SQL Sorgusu:", query);

    const result = await request.query(query);

    console.log("📊 SQL Sorgu Sonucu:", result.recordset);

    return result.recordset;
};

export const updateStockService = async (
    BarcodeNo: string | null,
    ProductName: string | null,
    StockCode: string | null,
    NewStock: number
): Promise<IBarcodeProduct[]> => {

    await poolConnect;

    console.log("📦 Gelen stok güncelleme isteği:", { BarcodeNo,ProductName,StockCode,NewStock });

    const request = pool.request();

    request.input("p_barcode_no", sql.NVarChar(25), BarcodeNo);
        request.input("p_stock_code", sql.NVarChar(25), StockCode);

    request.input("p_product_name", sql.NVarChar(25), ProductName);
    request.input("p_new_stock", sql.Int, NewStock);

    const query = `
        EXEC dbo.updateProductStock 
            @p_barcode_no = @p_barcode_no,
            @p_product_name = @p_product_name,    
                   @p_stock_code = @p_stock_code,

            @p_new_stock = @p_new_stock
    `;

    console.log("📝 Çalıştırılan SQL:", query);

    const result = await request.query(query);

    console.log("📊 Güncellenen ürün:", result.recordset);

    return result.recordset; // Güncellenmiş ürün satırı döner
};
