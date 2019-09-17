import mongoose from "mongoose";

export type InviteDocument = mongoose.Document & {
    firstName: String;
    surName: String;
    email:String;
    phone:Number;
};

const InviteSchema = new mongoose.Schema({
    firstName: String,
    surName: String,
    email:String,
    phone:Number,
}, { timestamps: true , strict: false});


export const Invite = mongoose.model<InviteDocument>("Invite", InviteSchema);
