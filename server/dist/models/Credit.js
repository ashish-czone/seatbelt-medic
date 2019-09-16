"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
const mongoose_1 = __importDefault(require("mongoose"));
const CreditSchema = new mongoose_1.default.Schema({
    student: String,
    date: Date,
    amount: { type: Number, default: 0 },
    txnType: String
}, { timestamps: true });
exports.Credit = mongoose_1.default.model("Credit", CreditSchema);
//# sourceMappingURL=Credit.js.map