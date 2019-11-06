"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
const mongoose_1 = __importDefault(require("mongoose"));
const PurchaseCodeSchema = new mongoose_1.default.Schema({
    purchaseCode: String,
    is_claimed: Boolean
}, { timestamps: true, strict: false });
exports.PurchaseCode = mongoose_1.default.model("purchasecode", PurchaseCodeSchema);
//# sourceMappingURL=PurchaseCode.js.map