"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
const mongoose_1 = __importDefault(require("mongoose"));
const BranchesSchema = new mongoose_1.default.Schema({
    location: String
}, { timestamps: true });
exports.Branches = mongoose_1.default.model("Branches", BranchesSchema);
//# sourceMappingURL=Branches.js.map