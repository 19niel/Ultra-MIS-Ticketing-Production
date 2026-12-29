import express from "express";
import {
  getItems,
  createItem,
  updateItem,
  deleteItem,
} from "../../controllers/admin/customizeController.js";

const router = express.Router();

router.get("/:type", getItems);
router.post("/:type", createItem);
router.put("/:type/:id", updateItem);
router.delete("/:type/:id", deleteItem);

export default router;
