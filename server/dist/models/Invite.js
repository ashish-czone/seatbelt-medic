"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
const mongoose_1 = __importDefault(require("mongoose"));
const InviteSchema = new mongoose_1.default.Schema({
    firstName: String,
    surName: String,
    email: String,
    mobileNumber: String,
    userId: String,
}, { timestamps: true, strict: false, toJSON: { virtuals: true } });
InviteSchema.virtual('user', {
    ref: 'User',
    localField: 'userId',
    foreignField: '_id',
    justOne: true
});
InviteSchema.virtual('contact', {
    ref: 'User',
    localField: 'email',
    foreignField: 'email',
    justOne: true
});
exports.Invite = mongoose_1.default.model("Invite", InviteSchema);
//# sourceMappingURL=Invite.js.map