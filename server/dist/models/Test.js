"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
const mongoose_1 = __importDefault(require("mongoose"));
const TestSchema = new mongoose_1.default.Schema({
    firstname: String,
    lastname: String,
    number: Number,
}, { timestamps: true, strict: false });
exports.Test = mongoose_1.default.model("Test", TestSchema);
//# sourceMappingURL=Test.js.map