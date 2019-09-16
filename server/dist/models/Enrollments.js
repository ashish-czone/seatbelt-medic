"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
const mongoose_1 = __importDefault(require("mongoose"));
const EnrollmentsSchema = new mongoose_1.default.Schema({
    student: String,
    batch: String,
    payment: Number,
}, { timestamps: true });
exports.Enrollments = mongoose_1.default.model("Enrollments", EnrollmentsSchema);
//# sourceMappingURL=Enrollments.js.map