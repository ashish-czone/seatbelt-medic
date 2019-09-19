"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
const mongoose_1 = __importDefault(require("mongoose"));
const CouponsSchema = new mongoose_1.default.Schema({
    amount: Number,
    validUntil: String
}, { timestamps: true });
exports.Coupons = mongoose_1.default.model("Coupons", CouponsSchema);
//# sourceMappingURL=Coupons.js.map