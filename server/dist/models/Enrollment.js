"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
const mongoose_1 = __importDefault(require("mongoose"));
const EnrollmentSchema = new mongoose_1.default.Schema({
    student: String,
    batch: String,
    payment: Number,
}, { timestamps: true });
exports.Enrollment = mongoose_1.default.model("Enrollment", EnrollmentSchema);
//# sourceMappingURL=Enrollment.js.map