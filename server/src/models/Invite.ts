import mongoose from "mongoose";

export type InviteDocument = mongoose.Document & {
    firstName: String;
    surName: String;
    email:String;
    mobileNumber:String;
    userId: String;
};

const InviteSchema = new mongoose.Schema({
    firstName: String,
    surName: String,
    email:String,
    mobileNumber:String,
    userId: String,
}, { timestamps: true , strict: false, toJSON: { virtuals: true }});

InviteSchema.virtual('user',{
    ref: 'User',
    localField: 'userId',
    foreignField: '_id',
    justOne: true
});
InviteSchema.virtual('contact',{
    ref: 'User',
    localField: 'email',
    foreignField: 'email',
    justOne: true
});

export const Invite = mongoose.model<InviteDocument>("Invite", InviteSchema);
