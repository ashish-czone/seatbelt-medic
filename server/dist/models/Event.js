"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
const mongoose_1 = __importDefault(require("mongoose"));
const EventSchema = new mongoose_1.default.Schema({
    title: String,
    description: String,
    media: Array
}, { timestamps: true, strict: false });
exports.Event = mongoose_1.default.model("Event", EventSchema);
//# sourceMappingURL=Event.js.map