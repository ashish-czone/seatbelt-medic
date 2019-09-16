"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
const mongoose_1 = __importDefault(require("mongoose"));
const CfModelSchema = new mongoose_1.default.Schema({ any: {} }, { timestamps: true, strict: false });
exports.CfModel = mongoose_1.default.model("CfModel", CfModelSchema);
//# sourceMappingURL=CfModel.js.map