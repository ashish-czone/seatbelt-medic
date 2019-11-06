"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
const mongoose_1 = __importDefault(require("mongoose"));
const AlertSchema = new mongoose_1.default.Schema({
    userId: String,
    location: {
        lat: String,
        long: String
    }
}, { timestamps: true, strict: false, toJSON: { virtuals: true } });
AlertSchema.virtual('user', {
    ref: 'User',
    localField: 'userId',
    foreignField: '_id',
    justOne: true
});
exports.Alert = mongoose_1.default.model("Alert", AlertSchema);
//# sourceMappingURL=Alert.js.map