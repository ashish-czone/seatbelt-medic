"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
const mongoose_1 = __importDefault(require("mongoose"));
const BatchesSchema = new mongoose_1.default.Schema({
    startDate: Date,
    days: Date,
    price: Number,
    coures: String
}, { timestamps: true });
exports.Batches = mongoose_1.default.model("Batches", BatchesSchema);
//# sourceMappingURL=Batches.js.map