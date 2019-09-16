"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
const mongoose_1 = __importDefault(require("mongoose"));
const ParticipantSchema = new mongoose_1.default.Schema({
    title: String,
    rsvp: String,
    userId: { type: mongoose_1.default.Schema.Types.ObjectId, ref: "User" },
}, { timestamps: true, strict: false });
exports.Participant = mongoose_1.default.model("Participant", ParticipantSchema);
//# sourceMappingURL=Participant.js.map