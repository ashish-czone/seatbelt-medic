"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
const mongoose_1 = __importDefault(require("mongoose"));
const CouponSchema = new mongoose_1.default.Schema({
    amount: { type: Number, default: 0 },
    validUntil: Date,
    select: String,
    dateRange: Array,
    file: String
}, { timestamps: true });
exports.Coupon = mongoose_1.default.model("Coupon", CouponSchema);
//# sourceMappingURL=Coupon.js.map