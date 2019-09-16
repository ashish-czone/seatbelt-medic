"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
const mongoose_1 = __importDefault(require("mongoose"));
const BranchSchema = new mongoose_1.default.Schema({
    location: String
}, { timestamps: true });
exports.Branch = mongoose_1.default.model("Branch", BranchSchema);
//# sourceMappingURL=Branch.js.map