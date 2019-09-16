"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
const mongoose_1 = __importDefault(require("mongoose"));
const BatchSchema = new mongoose_1.default.Schema({
    startDate: Date,
    days: String,
    price: { type: Number, default: 0 },
    coures: String
}, { timestamps: true });
exports.Batch = mongoose_1.default.model("Batch", BatchSchema);
//# sourceMappingURL=Batch.js.map