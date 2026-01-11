import { Router } from "express";
import { getBarcode, listProducts, updateProductStock } from "../controllers/productController";
import { loginController } from "../controllers/userController";

const router = Router();

// GET /api/stock/:barcode
router.get("/barcode/:barcode", getBarcode);
router.get("/products", listProducts);
router.put("/product/stock", updateProductStock);
router.post("/login", loginController);



export default router;
