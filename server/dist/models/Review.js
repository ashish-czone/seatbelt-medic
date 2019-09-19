"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
const mongoose_1 = __importDefault(require("mongoose"));
const ReviewSchema = new mongoose_1.default.Schema({
    rating: Number,
    comment: String,
    date: { type: Date, default: Date.now },
}, { timestamps: true });
exports.Review = mongoose_1.default.model("Review", ReviewSchema);
//# sourceMappingURL=Review.js.map