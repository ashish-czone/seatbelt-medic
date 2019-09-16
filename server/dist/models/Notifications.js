"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
const mongoose_1 = __importDefault(require("mongoose"));
const NotificationsSchema = new mongoose_1.default.Schema({
    title: String,
    description: String,
    media: Array,
    date: Date,
}, { timestamps: true });
exports.Notifications = mongoose_1.default.model("Notifications", NotificationsSchema);
//# sourceMappingURL=Notifications.js.map