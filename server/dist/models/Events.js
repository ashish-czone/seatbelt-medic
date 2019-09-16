"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
const mongoose_1 = __importDefault(require("mongoose"));
const EventsSchema = new mongoose_1.default.Schema({
    title: String,
    description: String,
    media: Array
}, { timestamps: true });
exports.Events = mongoose_1.default.model("Events", EventsSchema);
//# sourceMappingURL=Events.js.map