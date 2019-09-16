"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
const mongoose_1 = __importDefault(require("mongoose"));
const CategorieSchema = new mongoose_1.default.Schema({
    title: String,
    media: Array
}, { timestamps: true });
exports.Categorie = mongoose_1.default.model("Categorie", CategorieSchema);
//# sourceMappingURL=Categorie.js.map