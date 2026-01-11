import { Request, Response } from "express";
import { getBarcodeService } from "../services/productService";
import { listProductsService } from "../services/productService";
import { updateStockService } from "../services/productService";

export const getBarcode = async (req: Request, res: Response) => {
    try {
        
        const barcode = req.params.barcode;
        console.log("Received barcode:", barcode);

        if (!barcode) {
            return res.status(400).json({ message: "Barkod parametresi gerekli" });
        }

        const products = await getBarcodeService(barcode);

        if (products.length === 0) {
            return res.status(404).json({ message: "Ürün bulunamadı" });
        }

        return res.json(products);
    } catch (err) {
        console.error("StockController Error:", err);
        res.status(500).json({ message: "Sunucu hatası" });
    }
};


export const listProducts = async (req: Request, res: Response) => {
    try {
        const search = req.query.search as string | undefined;

        console.log("📥 Controller filtresi:", search);

        const products = await listProductsService(search);


        return res.json(products);
    } catch (err) {
        console.error("❌ listProducts Controller Hatası:", err);
        res.status(500).json({ message: "Sunucu hatası" });
    }
};


export const updateProductStock = async (req: Request, res: Response) => {
    try {
        const BarcodeNo = req.body.BarcodeNo?.trim() || null;
        const ProductName = req.body.ProductName?.trim() || null;
        const StockCode = req.body.StockCode?.trim() || null;
        const NewStock = Number(req.body.NewStock);

        if (!NewStock && NewStock !== 0) {
            return res.status(400).json({ message: "NewStock gereklidir" });
        }

        const updated = await updateStockService(
            BarcodeNo,
            ProductName,
            StockCode,
            NewStock
        );

        return res.json(updated);
    } catch (err) {
        console.error("❌ updateProductStock Hatası:", err);
        res.status(500).json({ message: "Sunucu hatası" });
    }
};


