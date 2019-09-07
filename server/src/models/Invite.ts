import mongoose from "mongoose";

export type InviteDocument = mongoose.Document & {
    title: string;

};

const InviteSchema = new mongoose.Schema({
    title: String,
}, { timestamps: true , strict: false});


export const Invite = mongoose.model<InviteDocument>("Invite", InviteSchema);
