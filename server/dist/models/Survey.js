"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
const mongoose_1 = __importDefault(require("mongoose"));
const SurveySchema = new mongoose_1.default.Schema({
    question: String,
    answer: String,
}, { timestamps: true, strict: false });
exports.Survey = mongoose_1.default.model("Survey", SurveySchema);
//# sourceMappingURL=Survey.js.map