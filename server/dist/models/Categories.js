"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
const mongoose_1 = __importDefault(require("mongoose"));
const CategoriesSchema = new mongoose_1.default.Schema({
    title: String,
    images: Array
}, { timestamps: true });
exports.Categories = mongoose_1.default.model("Categories", CategoriesSchema);
//# sourceMappingURL=Categories.js.map