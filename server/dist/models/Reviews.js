"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
const mongoose_1 = __importDefault(require("mongoose"));
const ReviewsSchema = new mongoose_1.default.Schema({
    rating: String,
    comment: String,
    date: Date
}, { timestamps: true });
exports.Reviews = mongoose_1.default.model("Reviews", ReviewsSchema);
//# sourceMappingURL=Reviews.js.map